From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] systemd-boot-builder.py: fix crash, clean up code
Date: Fri, 25 Feb 2022 15:19:39 +0000
Message-ID: <156798.rc814855532@nixpkgs.nixlore.dev>
In-Reply-To: <156798.patch.1316910b761f@nixpkgs.nixlore.dev>
References: <156798@nixpkgs.nixlore.dev> <156798.patch.1316910b761f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156798#discussion_r814855532
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -1,42 +1,36 @@
> [...]
> +class SystemIdentifier(NamedTuple):
> +    profile: Optional[str]
> +    generation: int
> +    specialisation: Optional[str]
> +
> +
> +def profile_path(profile: Optional[str]) -> str:
> +    return "/nix/var/nix/profiles/" + (f"system-profiles/{profile}" if profile else "system")

Avoid string concatenation when the strings represent paths. Instead, use `pathlib` and the `/` operator.
