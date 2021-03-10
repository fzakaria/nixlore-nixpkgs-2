From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coqPackages.multinomials: 1.5.2 -> 1.5.4
Date: Wed, 10 Mar 2021 13:14:45 +0000
Message-ID: <115427.rc591491140@nixpkgs.nixlore.dev>
In-Reply-To: <115427.rc591442071@nixpkgs.nixlore.dev>
References: <115427@nixpkgs.nixlore.dev> <115427.rc591442071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115427#discussion_r591491140
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/multinomials/default.nix b/pkgs/development/coq-modules/multinomials/default.nix
> @@ -1,18 +1,22 @@
> [...]
>  
>    namePrefix = [ "coq" "mathcomp" ];
>    pname = "multinomials";
>    owner = "math-comp";
>    inherit version;
>    defaultVersion =  with versions; switch [ coq.version mathcomp.version ] [
> +      { cases = [ (range "8.10" "8.13") "1.12.0" ];             out = "1.5.4"; }
> +      { cases = [ (range "8.10" "8.12") "1.12.0" ];             out = "1.5.3"; }

Although it could also be considered as a documentation for the compatibility of 1.5.3 release.
Moreover if I reified the list (by moving the call to `switch` to the `mkCoqDerivation`, which I have been tempted to do for some time...) it could also act as an actual compatibility checker... So... as dead codes go, I'd say this one is more relevant than usual...
