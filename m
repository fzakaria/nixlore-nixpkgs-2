From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balena-cli: fix linux binary with patchelf
Date: Mon, 20 Mar 2023 11:29:04 +0000
Message-ID: <222139.rc1141978962@nixpkgs.nixlore.dev>
In-Reply-To: <222139.rc1141935336@nixpkgs.nixlore.dev>
References: <222139@nixpkgs.nixlore.dev> <222139.rc1141935336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222139#discussion_r1141978962
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/balena-cli/default.nix b/pkgs/tools/admin/balena-cli/default.nix
> @@ -21,27 +21,63 @@ let
> [...]
> +          location=$(expr $location + $var_skip)
> +          value=$(dd if=$out/balena iflag=count_bytes,skip_bytes skip=$location \
> +                     bs=1 count=$var_select status=none)
> +          value=$(expr $shift_by + $value)
> +          echo -n $value | dd of=$out/balena bs=1 seek=$location conv=notrunc
> +        }
> +        fix_offset PAYLOAD_POSITION
> +        fix_offset PRELUDE_POSITION

Congrats for the fix.
