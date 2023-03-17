From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Fri, 17 Mar 2023 01:54:45 +0000
Message-ID: <221109.rc1139557638@nixpkgs.nixlore.dev>
In-Reply-To: <221109.rc1139475916@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.rc1139475916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1139557638
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
> @@ -87,16 +83,23 @@ let
> [...]
> +  in {
>      config = {
>        _module.args = {
> -        inherit noUserModules baseModules extraModules modules;
> +        inherit extraModules;
> +        noUserModules = lib.mkOverride higherThanDefaultPriority noUserModules;
> +        baseModules = lib.mkOverride higherThanDefaultPriority baseModules;
> +        modules = lib.mkOverride higherThanDefaultPriority modules;

Instead of an actual extra file, we could also hide the legacy support code behind a feature flag. That way we can even enforce that the feature flag is the only way to reach that code. No accidental usages!
