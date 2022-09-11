From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/language-frameworks/coq: add explanation of how to override packages
Date: Sun, 11 Sep 2022 15:49:40 +0000
Message-ID: <190795.rc967849646@nixpkgs.nixlore.dev>
In-Reply-To: <190795.patch.6cc6850fe23d@nixpkgs.nixlore.dev>
References: <190795@nixpkgs.nixlore.dev> <190795.patch.6cc6850fe23d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190795#discussion_r967849646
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

Here you should probably remind that the `version` argument to a coq derivation has special support for a whole range of additional things beyond known versions. Quoting from the doc above:

>* if it is a majorMinor `"x.y"` prefix of a known released version (as defined above), then the latest `"x.y.z"` known released version is selected (for the ordering given by `versionAtLeast`),
>* if it is a path or a string representing an absolute path (i.e. starting with `"/"`), the provided path is selected as a source, and the `version` attribute of the resulting derivation is set to `"dev"`,
>* if it is a string of the form `owner:branch` then it tries to download the `branch` of owner `owner` for a project of the same name using the same vcs, and the `version` attribute of the resulting derivation is set to `"dev"`, additionally if the owner is not provided (i.e. if the `owner:` prefix is missing), it defaults to the original owner of the package (see below),
>* if it is a string of the form `"#N"`, and the domain is github, then it tries to download the current head of the pull request `#N` from github,
