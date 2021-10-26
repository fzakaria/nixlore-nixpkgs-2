From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytm: init at 1.2.0
Date: Tue, 26 Oct 2021 01:55:58 +0000
Message-ID: <142609.rc736083823@nixpkgs.nixlore.dev>
In-Reply-To: <142609.patch.9d03ddeca9a4@nixpkgs.nixlore.dev>
References: <142609@nixpkgs.nixlore.dev> <142609.patch.9d03ddeca9a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142609#discussion_r736083823
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytm/default.nix b/pkgs/development/python-modules/pytm/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, graphviz
> +, pandoc
> +, plantuml
> +}:
> +
> +let
> +  pydal' = pydal.overrideAttrs (old: rec {
> +    version = "20200714.1";

Sorry I think I need to revisit this. AFAICT there is no upper bound on the upstream version: https://github.com/izar/pytm/blob/572b16536f6e67c8fe7f09e8d36b1afd12df7771/requirements.txt#L1 so we shouldn't have to pin to an older version, right? This should be unnecessary I think
