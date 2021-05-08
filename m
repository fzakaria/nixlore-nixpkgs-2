From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.language-docker: unbreak
Date: Sat, 08 May 2021 18:28:13 +0000
Message-ID: <122216.rc628781241@nixpkgs.nixlore.dev>
In-Reply-To: <122216.patch.39ba509c71ff@nixpkgs.nixlore.dev>
References: <122216@nixpkgs.nixlore.dev> <122216.patch.39ba509c71ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122216#discussion_r628781241
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1905,4 +1905,16 @@ self: super: {
> [...]
>  
> +  # Test assets missing from sdist
> +  # https://github.com/hadolint/language-docker/issues/63
> +  language-docker = overrideSrc super.language-docker {
> +    src = pkgs.fetchFromGitHub {
> +      owner = "hadolint";
> +      repo = "language-docker";
> +      rev = "refs/tags/${super.language-docker.version}";

```suggestion
      rev = super.language-docker.version;
```
