From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] detekt: init at 1.22.0
Date: Fri, 16 Dec 2022 19:44:38 +0000
Message-ID: <205421.rc1051100879@nixpkgs.nixlore.dev>
In-Reply-To: <205421.patch.4ff5fe8b109d@nixpkgs.nixlore.dev>
References: <205421@nixpkgs.nixlore.dev> <205421.patch.4ff5fe8b109d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205421#discussion_r1051100879
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/detekt/default.nix b/pkgs/development/tools/detekt/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  installPhase = ''
> +    pwd
> +    ./gradlew :detekt-cli:distZip
> +    mkdir $out
> +    unzip detekt-cli/build/distributions/detekt-cli-1.22.0.zip -d $out
> +    mv $out/detekt-cli-${version}/* $out
> +    rm -rf $out/detekt-cli-${version}
> +    rm -rf *

This is not needed, Nix takes care of removing artifacts.
