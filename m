From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 5.7.18, nixos/firefly-iii: init
Date: Mon, 26 Sep 2022 15:30:54 +0000
Message-ID: <184362.rc980198391@nixpkgs.nixlore.dev>
In-Reply-To: <184362.patch.3eed576c84f9@nixpkgs.nixlore.dev>
References: <184362@nixpkgs.nixlore.dev> <184362.patch.3eed576c84f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184362#discussion_r980198391
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/firefly-iii.nix b/nixos/modules/services/web-apps/firefly-iii.nix
> @@ -0,0 +1,438 @@
> [...]
> +          fireflyEnvVars = generators.toKeyValue {
> +            mkKeyValue = flip generators.mkKeyValueDefault "=" {
> +              mkValueString = v: with builtins;
> +                if isInt         v then toString v
> +                else if isString v then v
> +                else if true  == v then "true"
> +                else if false == v then "false"
> +                else if isSecret v then hashString "sha256" v._secret

If the `appKeyFile` is specified as path, `hashString` can not be used. I think you meant to use `hashFile`?
