From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Sun, 23 Aug 2020 22:35:52 +0000
Message-ID: <89775.rc475275661@nixpkgs.nixlore.dev>
In-Reply-To: <89775.patch.5b91d4ab6574@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev> <89775.patch.5b91d4ab6574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#discussion_r475275661
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
> @@ -28,47 +36,58 @@ let
> [...]
> +  in
> +  stdenv.mkDerivation {
> +    name = "androidenv-repo-json";
> +    buildInputs = [ mkRepoRuby ];
> +    preferLocalBuild = true;
> +    unpackPhase = "true";
> +    buildPhase = ''
> +      ruby ${./mkrepo.rb} ${builtins.concatStringsSep " " mkRepoRubyArguments} > repo.json

Is there a better way to generate arguments for commands?
