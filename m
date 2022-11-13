From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wtwitch: init at 2.6.0
Date: Sun, 13 Nov 2022 21:15:05 +0000
Message-ID: <200148.rc1020965053@nixpkgs.nixlore.dev>
In-Reply-To: <200148.rc1016503462@nixpkgs.nixlore.dev>
References: <200148@nixpkgs.nixlore.dev> <200148.rc1016503462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200148#discussion_r1020965053
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/wtwitch/default.nix b/pkgs/tools/video/wtwitch/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  nativeBuildInputs = [ scdoc installShellFiles makeWrapper ];
> +
> +  installPhase = ''
> +    installManPage wtwitch.1
> +    installShellCompletion --bash --name wtwitch.bash src/wtwitch-completion.bash
> +    installShellCompletion --zsh --name _wtwitch src/_wtwitch
> +    install -Dm755 src/wtwitch $out/bin/.wrapped/wtwitch
> +    makeWrapper $out/bin/.wrapped/wtwitch $out/bin/wtwitch \

The help message tells you to execute ``wtwitch help`` instead.
