From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/create_ap: add module
Date: Wed, 20 Apr 2022 10:52:50 +0000
Message-ID: <168510.rc853998442@nixpkgs.nixlore.dev>
In-Reply-To: <168510.patch.2c8c5e22eb50@nixpkgs.nixlore.dev>
References: <168510@nixpkgs.nixlore.dev> <168510.patch.2c8c5e22eb50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168510#discussion_r853998442
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/linux-wifi-hotspot/default.nix b/pkgs/os-specific/linux/linux-wifi-hotspot/default.nix
> @@ -44,6 +45,8 @@ stdenv.mkDerivation rec {
>      substituteInPlace ./src/scripts/create_ap.service \
>        --replace "/usr/bin/create_ap" "$out/bin/create_cap" \
>        --replace "/etc/create_ap.conf" "$out/etc/create_cap.conf"

also this won't work, there is no such binary as `create_cap`.

i don't think we should use the upstream systemd service, as we are rendering our own in the service. this seems a much better option to me, so you could simply drop it from the package

```suggestion
```
