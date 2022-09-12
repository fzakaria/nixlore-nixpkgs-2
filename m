From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/language-frameworks/coq: add explanation of how to override packages
Date: Mon, 12 Sep 2022 08:36:03 +0000
Message-ID: <190795.rc968136151@nixpkgs.nixlore.dev>
In-Reply-To: <190795.rc967849646@nixpkgs.nixlore.dev>
References: <190795@nixpkgs.nixlore.dev> <190795.rc967849646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190795#discussion_r968136151
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/coq.section.md b/doc/languages-frameworks/coq.section.md
> @@ -88,3 +88,58 @@ with lib; mkCoqDerivation {
> [...]
> +
> +```nix
> +coqPackages.multinomials.override {
> +  version = "1.5.1";
> +}
> +```
> +
> +Note that the derivation has to already know about the version you're trying to pass in.  For instance, the `multinomials` derivation above knows about the versions `1.5.2`, `1.5.1`, `1.5.0`, `1.5.0`, `1.4`, `1.3`, `1.2`, `1.1`, and `1.0`.  But if you tried to pass in version `2.0`, you would get a failure when you tried to build.  See the next section for how to add new versions.

The additional sentence does not suggest that the `version` attribute also supports building versions that it doesn't know about. I suggest editing one of the previous sentences ("Note that the derivation has to already know about the version you're trying to pass in.") to convey this piece of information.
