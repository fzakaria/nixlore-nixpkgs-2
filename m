From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/options: Add more options to mkPackageOption
Date: Sat, 25 Feb 2023 23:00:05 +0000
Message-ID: <161084.rc1117990919@nixpkgs.nixlore.dev>
In-Reply-To: <161084.patch.6c13fc3a8fce@nixpkgs.nixlore.dev>
References: <161084@nixpkgs.nixlore.dev> <161084.patch.6c13fc3a8fce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161084#discussion_r1117990919
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -107,17 +110,28 @@ rec {
> [...]
> 
> -     You can omit the default path if the name of the option is also attribute path in nixpkgs.
> +     The default argument can be omitted if the provided name is
> +     an attribute of pkgs (if name is a string) or a
> +     valid attribute path in pkgs (if name is a list).
> 
> -     Type: mkPackageOption :: pkgs -> string -> { default :: [string]; example :: null | string | [string]; } -> option
> +     If you wish to explicitly provide no default, pass `null` as `default`.

but you are passing a default: `null`. it's even typed as optional.

is this common enough to have generic handling? maybe it's overall more useful to *actually* not set a default if `null`, and always type as `package`?
