From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: build Arc from source
Date: Sun, 10 Jan 2021 19:20:42 +0000
Message-ID: <108274.rc554610838@nixpkgs.nixlore.dev>
In-Reply-To: <108274.rc554597483@nixpkgs.nixlore.dev>
References: <108274@nixpkgs.nixlore.dev> <108274.rc554597483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108274#discussion_r554610838
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
> @@ -63,15 +91,26 @@ let
> [...]
>      # so this is not really an issue.
> -    buildPhase = ''
> -      ${preBuild}
> -      gradle --no-daemon desktop:dist -Pbuildversion=${buildVersion}
> -      gradle --no-daemon server:dist -Pbuildversion=${buildVersion}
> +    buildPhase = preBuild + ''
> +      cat << EOF >> build.gradle
> +      task resolveDependencies {

Good idea, we'll find out: https://github.com/Anuken/Mindustry/pull/4302
