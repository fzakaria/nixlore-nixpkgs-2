From: "acarrico" <acarrico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MythTV was not compiled with HDHOMERUN support
Date: Tue, 24 Jan 2023 02:15:43 +0000
Message-ID: <212349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212349
X-GitHub-Login: acarrico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MythTV was not compiled with HDHOMERUN support. To reproduce, start the server configured for an hdhomerun tuner. See this error in the systemd journal:

```
Jan 23 13:24:21 silver mythbackend[630799]: HDHOMERUN card configured on video device 1018A2D1,
Jan 23 13:24:21 silver mythbackend[630799]: but MythTV was not compiled with HDHOMERUN support.
Jan 23 13:24:21 silver mythbackend[630799]: Recompile MythTV with HDHOMERUN support or remove the card
Jan 23 13:24:21 silver mythbackend[630799]: from the configuration and restart MythTV.
```

This issue just requires adding ```libhdhomerun``` to the ```buildInputs```. I have recompiled and tested with the libhdhomerun library, and it fixes the issue. I'll create a PR with the change, hopefully someone can pull it, @titanous is listed as the maintainer.

```console
[root@silver:/etc/nixos]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.12, NixOS, 22.11 (Raccoon), 22.11.1777.cdead16a444`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11, nixos-unstable, nixpkgs-unstable"`
 - channels(acarrico): `"nixos-22.05, nixos-21.05-21.05, nixos-22.05-22.05, nixos-unstable, nixpkgs-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212349
