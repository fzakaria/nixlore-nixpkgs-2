From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherlock: init at 0.14.0
Date: Mon, 09 Aug 2021 10:40:13 +0000
Message-ID: <133224.rc685085558@nixpkgs.nixlore.dev>
In-Reply-To: <133224.rc685045669@nixpkgs.nixlore.dev>
References: <133224@nixpkgs.nixlore.dev> <133224.rc685045669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133224#discussion_r685085558
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sherlock/default.nix b/pkgs/tools/security/sherlock/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  buildInputs = [ pyenv makeWrapper ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    mkdir -p $out/bin/resources
> +    cp ./sherlock/*.py $out/bin/
> +    cp --recursive ./sherlock/resources/ $out/bin/

Sherlock relies on resources to be located under the same directory as sherlock script. I can patch sherlock script file so that resources can go under share.
https://github.com/sherlock-project/sherlock/blob/d0177bcfb4acc569908b263a88e045c8f7bf5cca/sherlock/sherlock.py#L565
