From: "SubhrajyotiSen" <SubhrajyotiSen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] detekt: init at 1.22.0
Date: Sat, 14 Jan 2023 07:15:02 +0000
Message-ID: <205421.rc1070229179@nixpkgs.nixlore.dev>
In-Reply-To: <205421.rc1051119377@nixpkgs.nixlore.dev>
References: <205421@nixpkgs.nixlore.dev> <205421.rc1051119377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205421#discussion_r1070229179
X-GitHub-Login: SubhrajyotiSen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/detekt/default.nix b/pkgs/development/tools/detekt/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  nativeBuildInputs = [ unzip makeWrapper ];
> +
> +  preBuild = ''
> +    export JAVA_HOME=${jre_headless}
> +  '';
> +
> +  installPhase = ''
> +    ./gradlew :detekt-cli:distZip

Thanks for the info and all the help. I looked up similar projects inside nixpkgs and figured that I have to download the dependencies before the install phase and then fetch the deps from a local repository in the installphase. 
I will give this another try when I have more time. So closing this PR for now.
