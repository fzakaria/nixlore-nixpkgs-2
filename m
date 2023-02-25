From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/options: Add more options to mkPackageOption
Date: Sat, 25 Feb 2023 23:37:39 +0000
Message-ID: <161084.rc1117994338@nixpkgs.nixlore.dev>
In-Reply-To: <161084.rc1117990919@nixpkgs.nixlore.dev>
References: <161084@nixpkgs.nixlore.dev> <161084.rc1117990919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161084#discussion_r1117994338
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

we just did, an they're about even (one more unset default than null default). total count is very low though, 21 instances in total. so either is probably fine, but on balance not setting a default seems to be slightly more useful
