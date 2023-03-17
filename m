From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Fri, 17 Mar 2023 00:14:45 +0000
Message-ID: <221109.rc1139475916@nixpkgs.nixlore.dev>
In-Reply-To: <221109.patch.323f9ffa6e62@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.patch.323f9ffa6e62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1139475916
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

This is a little disappointing. I was hoping that this file would not have to reimplement these things. It is quite complicated.

Suppose we add `baseModules` to the new function. Wouldn't that allow us to avoid redoing the whole module argument business?
Of course adding that is not great for simplifying the interface, but the distinction between it and `baseModules` is useful for code that needs to interact with specialisations, and some users will need it for that.
