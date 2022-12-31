From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/photoprism: init module
Date: Sat, 31 Dec 2022 16:02:37 +0000
Message-ID: <207567.rc1059659334@nixpkgs.nixlore.dev>
In-Reply-To: <207567.rc1057805942@nixpkgs.nixlore.dev>
References: <207567@nixpkgs.nixlore.dev> <207567.rc1057805942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207567#discussion_r1059659334
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/photoprism.nix b/nixos/modules/services/web-apps/photoprism.nix
> @@ -0,0 +1,152 @@
> [...]
> +      ${setupEnv}
> +      exec ${cfg.package}/bin/photoprism "$@"
> +    '';
> +in
> +{
> +  meta.maintainers = with lib.maintainers; [ stunkymonkey ];
> +
> +  options.services.photoprism = with lib; {

it's just the same argument against `with` that's been repeated many times: the scoping rules of `with` are somewhat confusing, ordering *all* names imported by a with *after* all names visible outside of the with. eg `let x = 1; in with { x = 2; }; x` yields 1, not 2.

one exception to this rule we think is reasonable is a `with` chain at the start of a file/module, ie `{ config, lib, ... }: with lib; ...`. these are restricted enough to make this one with benign (also since it's very unlikely anyone would attempt to introduce bindings shadowing the arguments).
