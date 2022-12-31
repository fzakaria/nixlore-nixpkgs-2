From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/photoprism: init module
Date: Sat, 31 Dec 2022 16:28:54 +0000
Message-ID: <207567.rc1059661242@nixpkgs.nixlore.dev>
In-Reply-To: <207567.rc1057805942@nixpkgs.nixlore.dev>
References: <207567@nixpkgs.nixlore.dev> <207567.rc1057805942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207567#discussion_r1059661242
X-GitHub-Login: Stunkymonkey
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

I agree that in combination with `let` this is not clear.
But here the scope is very clear.
If you look at packages and search for e.g. "meta = with lib; {"
```
$ grep -r "meta = with lib; {" | wc -l
18937
```
So this kind is used nearly everywhere.
