From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/language-frameworks/coq: add explanation of how to override packages
Date: Sun, 11 Sep 2022 17:07:00 +0000
Message-ID: <190795.rc967859169@nixpkgs.nixlore.dev>
In-Reply-To: <190795.rc967849646@nixpkgs.nixlore.dev>
References: <190795@nixpkgs.nixlore.dev> <190795.rc967849646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190795#discussion_r967859169
X-GitHub-Login: cdepillabout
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

Good call.

I added a little note in b24c9093106 that tells the user to refer to the above section for the different values that can be passed to `version`.
