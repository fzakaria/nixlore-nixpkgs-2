From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: fix code snippet for installing Agda
Date: Mon, 01 Mar 2021 14:33:13 +0000
Message-ID: <110491.rc584757636@nixpkgs.nixlore.dev>
In-Reply-To: <110491.rc584756298@nixpkgs.nixlore.dev>
References: <110491@nixpkgs.nixlore.dev> <110491.rc584756298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110491#discussion_r584757636
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
> @@ -27,9 +30,65 @@ agda.withPackages (p: [ p.standard-library ])
> [...]
> +You can also reference a GitHub repository
> +```
> +agda.withPackages (p: [
> +  (p.standard-library.overrideAttrs (oldAttrs: {
> +    src =  fetchFromGitHub {
> +      repo = "agda-stdlib";
> +      owner = "agda";
> +      rev = "v${version}";

If the hash is a concrete version, set `version` to something concrete as well, I'd recommend
