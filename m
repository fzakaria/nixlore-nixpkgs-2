From: "virusdave" <virusdave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Tweak nginx config for Let's Encrypt ACME challenges
Date: Mon, 17 Oct 2022 16:20:46 +0000
Message-ID: <195745.c1281129783@nixpkgs.nixlore.dev>
In-Reply-To: <195745@nixpkgs.nixlore.dev>
References: <195745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195745#issuecomment-1281129783
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cosmetical changes:
> 
> ```diff
> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> index 92b0f1fa261..091edc5c618 100644
> --- a/nixos/modules/services/web-servers/nginx/default.nix
> +++ b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -278,7 +278,7 @@ let
>            # Disable other regex-match locations if this prefix matches, otherwise "seemingly
>            # sensible defensive rejection" location clauses (like WordPress's deny-all for "~ /\\.")
>            # will override this match :(
> -          location ^ ~/.well-known/acme-challenge {
> +          location ~ ^/.well-known/acme-challenge {
>              ${optionalString (vhost.acmeFallbackHost != null) "try_files $uri @acme-fallback;"}
>              ${optionalString (vhost.acmeRoot != null) "root ${vhost.acmeRoot};"}
>              auth_basic off;
> ```

I'm obviously willing to make this change if it's the reviewer consensus.  And in most cases, it'll have the same effect, _however_ let me note:
* These are not semantically equivalent configurations
* The suggested change is less efficient in terms of CPU for request processing for URL matching (as it still does prefix matching pass but _also_ does the regex matching pass as well, and could thus end up doing match attempts on other regex location clauses that precede the eventual acme matching clause).
* The suggested change is also potentially more brittle, in that the choice of _which_ location clause matches via regex depends upon the eventual ordering of regex clauses in the config.  Thus, if the problematic wordpress-related deny match ended up _above_ the acme-related accept match somehow, it would still be conflicting in the same non-obvious manner as this PR intends to fix.  That is, there's an inherent ordering constraint between the two separate configuration snippets, but this fact isn't cleanly and clearly expressed anywhere.  Admittedly, i'm not the most familiar with all of the nixos module option api, so perhaps there's some way to express this constraint to force the acme-related one to always go first, or perhaps there's a way to add testing to assert that this happens, but I'm not sure.

So i would suggest we leave the acme-related accept match as a "prefix match which disables the subsequent regex pass" style.
