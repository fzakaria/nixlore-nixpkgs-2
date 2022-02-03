From: "D4Delta" <D4Delta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin: NVENC transcoding does not work
Date: Thu, 03 Feb 2022 18:32:06 +0000
Message-ID: <152008.c1029281497@nixpkgs.nixlore.dev>
In-Reply-To: <152008@nixpkgs.nixlore.dev>
References: <152008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152008#issuecomment-1029281497
X-GitHub-Login: D4Delta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, for everyone waiting for this to be fixed ~upstream~, add this in your `configuration.nix` to fix NVDEC and NVENC:

```
systemd.services."jellyfin".serviceConfig = {
  DeviceAllow = pkgs.lib.mkForce [ "char-drm rw" "char-nvidia-frontend rw" "char-nvidia-uvm rw" ];
  PrivateDevices = pkgs.lib.mkForce true;
  RestrictAddressFamilies = pkgs.lib.mkForce [ "AF_UNIX" "AF_NETLINK" "AF_INET" "AF_INET6" ];
};
```
