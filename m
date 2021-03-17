From: "simon-weber" <simon-weber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: k3s: package wg-add.sh script
Date: Wed, 17 Mar 2021 22:25:27 +0000
Message-ID: <116679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116679
X-GitHub-Login: simon-weber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
k3s provides a [wg-add.sh script](https://github.com/k3s-io/k3s/blob/master/scripts/wg-add.sh) that is used when `--flannel-backend=wireguard` is passed to the server. Since it's not included in the k3s package, k3s errors out during startup when wireguard support is enabled.

I managed to get it working by downloading and packaging it like this:
```
pkgs.runCommandLocal "my-script.sh" {
  script = ./wg-add.sh;
  nativeBuildInputs = [ pkgs.makeWrapper ];
} ''
  makeWrapper $script $out/bin/wg-add.sh \
  --prefix PATH : ${lib.makeBinPath [ pkgs.bash pkgs.kmod ]}
```

And then added it to my nixos config via an overlay:
```
systemd.services.k3s.path = [pkgs.bash pkgs.wireguard pkgs.wireguard-tools pkgs.wgAdd];
```

I'm not actually sure which (if any) of those dependencies are necessary -- my first guess worked, so I stopped messing with it 😁 

See also https://github.com/NixOS/nixpkgs/issues/98090, which is a similar script (I copied the issue template from there).

**Notify maintainers**
@euank

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116679
