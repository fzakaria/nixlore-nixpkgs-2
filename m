From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lookatme: init at 2.3.2
Date: Wed, 09 Feb 2022 15:12:32 +0000
Message-ID: <158323.rc802768335@nixpkgs.nixlore.dev>
In-Reply-To: <158323.rc802702862@nixpkgs.nixlore.dev>
References: <158323@nixpkgs.nixlore.dev> <158323.rc802702862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158323#discussion_r802768335
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lookatme/default.nix b/pkgs/tools/misc/lookatme/default.nix
> @@ -0,0 +1,57 @@
> +{ lib, python3, fetchFromGitHub }:
> +
> +let
> +  py = python3.override {
> +    packageOverrides = self: super: {
> +      self = py;
> +      # use click 7
> +      click = self.callPackage ../../../development/python2-modules/click/default.nix { };

Yeah that sounds good. I'm not sure how `buildPythonApplication`/`fetchPypi` work exactly but you can probably change `src =` to be `src = ./your-repo-with-changes;`

I'd note a major version change from v7 to v8 probably has some breaking changes that'll need some modifications in the python code, especially since the requirements.txt explicitly says not v8 currently.

For submitting the updated nix derivation you could either pull the existing 2.3.2 version and patch it, or wait for 2.3.3 with your changes. (example of a patch fixing something ahead of a new release https://github.com/NixOS/nixpkgs/pull/158707/files#diff-e8c4f9d22def9371b17eb15d3f5df0dd00e177ff96deea05a265222880ec7cb6R15-R22)
