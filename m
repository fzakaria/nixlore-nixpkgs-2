From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 5.7.18, nixos/firefly-iii: init
Date: Sat, 14 Jan 2023 16:05:57 +0000
Message-ID: <184362.rc1070315054@nixpkgs.nixlore.dev>
In-Reply-To: <184362.rc980198391@nixpkgs.nixlore.dev>
References: <184362@nixpkgs.nixlore.dev> <184362.rc980198391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184362#discussion_r1070315054
X-GitHub-Login: eliandoran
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

@timhae , I think it's OK now, although I can't seem to remember when I got this actually fixed:

```nix
else if isSecret     v then
                  if (isString v._secret) then
                    hashString "sha256" v._secret
                  else
                    hashString "sha256" (builtins.readFile v._secret)
```
