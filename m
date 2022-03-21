From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Mon, 21 Mar 2022 02:41:24 +0000
Message-ID: <164943.rc830721135@nixpkgs.nixlore.dev>
In-Reply-To: <164943.patch.b7c62b8238db@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.patch.b7c62b8238db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r830721135
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -396,6 +396,13 @@ in rec {
>        text = commonUnitText def +
>          ''
>            [Service]
> +          ${let env = def.environment;
> +            in concatMapStrings (n:
> +              let s = optionalString (env.${n} != null)
> +                "Environment=${builtins.toJSON "${n}=${env.${n}}"}\n";

Cheeky.
```suggestion
                "Environment=${''"${n}=${env.${n}}"''}\n";
```
