From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcehut: fix build
Date: Sun, 30 Oct 2022 16:42:26 +0000
Message-ID: <198586.rc1008893704@nixpkgs.nixlore.dev>
In-Reply-To: <198586.rc1008788928@nixpkgs.nixlore.dev>
References: <198586@nixpkgs.nixlore.dev> <198586.rc1008788928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198586#discussion_r1008893704
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/core.nix b/pkgs/applications/version-management/sourcehut/core.nix
> @@ -92,6 +89,13 @@ buildPythonPackage rec {
> [...]
>    pythonImportsCheck = [ "srht" ];
>  
> +  # "actual" is a misnomer. We need to pass through these inputs to dependent services but we also don't want
> +  # to pass through hooks, because we don't want hooks to run twice (when it's possible for them to do so).
> +  passthru.actualNativeBuildInputs = [
> +    sassc
> +    nodejs
> +  ];

> 1. What do you think of calling this `coreSrhtNativeBuildInputs`? This emphasizes that the source of the inputs is the `core.sr.ht` repo. Or, `sharedSrhtNativeBuildInputs`, which speaks to the purpose of the `core.sr.ht` repo as a container for "code shared among all sr.ht projects" (c.f. the [README](https://git.sr.ht/~sircmpwn/core.sr.ht)).

I like the sound of `sharedNativeBuildInputs` (which in usage would be `srht.sharedNativeBuildInputs`), thanks!

> 2. Moving this comment to the definition of `nativeBuildInputs` a few lines above can be better. I feel that, aside from explanation, the main impact of the comment is to discourage depending on `nativeBuildInputs` directly, which makes sense when next to the property itself. It could offer a warning to not use it because [insert your explanation of non-idempotent hooks being added more than once].

I've moved the comment and reworded it a bit -- let me know what you think. (Is the passthru fine where it is, though? They're so far apart, so not sure.)
