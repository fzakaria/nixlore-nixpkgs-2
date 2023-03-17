From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Fri, 17 Mar 2023 01:21:01 +0000
Message-ID: <221109.rc1139527499@nixpkgs.nixlore.dev>
In-Reply-To: <221109.rc1139475916@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.rc1139475916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1139527499
X-GitHub-Login: blaggacao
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

Avoid this all together only works if we _also_ expose `noUserModules`.

Both would be a _concession_ to path-dependency of the legacy entrypoint and a missed clean-up opportunity.

Since this here would become legacy, that implies, on the long term, it may eventually fall into disuse and go away, the problem of a contrived implementation here also resolves with (enough) patience, alone.

My preference would be to follow through in a green field redesign and _really_ make it unambiguous that `lib` is going to be the _only_ exception to the rule that the module system should be used to configure itself.
