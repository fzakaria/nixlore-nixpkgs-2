From: "critbase" <critbase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-language-server: init at 1.1.1
Date: Tue, 25 May 2021 03:05:49 +0000
Message-ID: <118348.rc638419990@nixpkgs.nixlore.dev>
In-Reply-To: <118348.rc638114293@nixpkgs.nixlore.dev>
References: <118348@nixpkgs.nixlore.dev> <118348.rc638114293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118348#discussion_r638419990
X-GitHub-Login: critbase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kotlin-language-server/default.nix b/pkgs/development/tools/kotlin-language-server/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    sha256 = "4z6rpu3FYQRLNYeDo3NvTGTrV2/CMzUvQ+X3ZGNqszc=";
> +  };
> +
> +  nativeBuildInputs = [ jdk11 gradle kotlin unzip ];
> +  buildInputs = [ jdk11 kotlin ];
> +  buildPhase = ''
> +    export GRADLE_USER_HOME=$(mktemp -d);
> +    gradle --no-daemon --offline --init-script ${gradleInit} -Porg.gradle.java.installations.auto-download=false -Dorg.gradle.java.home=${jdk11.home} :server:distZip

I think it's similar enough. I'll go ahead and do this.
