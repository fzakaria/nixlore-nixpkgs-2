From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcehut: fix build
Date: Sun, 30 Oct 2022 16:53:24 +0000
Message-ID: <198586.rc1008895048@nixpkgs.nixlore.dev>
In-Reply-To: <198586.rc1008788928@nixpkgs.nixlore.dev>
References: <198586@nixpkgs.nixlore.dev> <198586.rc1008788928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198586#discussion_r1008895048
X-GitHub-Login: tjni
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

I think it's fine.
