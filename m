From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Mon, 21 Mar 2022 03:15:05 +0000
Message-ID: <164943.rc830728819@nixpkgs.nixlore.dev>
In-Reply-To: <164943.rc830721135@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.rc830721135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r830728819
X-GitHub-Login: ElvishJerricco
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

This is how it was done in the regular service version of this. For instance, what if your `env.${n}` has a `\n` character in it? With `toJSON` it'll get properly encoded, whereas that would corrupt the unit file.
