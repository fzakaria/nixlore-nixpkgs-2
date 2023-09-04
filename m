From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] remnote: refactor code
Date: Mon, 04 Sep 2023 12:01:59 +0000
Message-ID: <251774.rc1314858069@nixpkgs.nixlore.dev>
In-Reply-To: <251774.rc1314309613@nixpkgs.nixlore.dev>
References: <251774@nixpkgs.nixlore.dev> <251774.rc1314309613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251774#discussion_r1314858069
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/remnote/default.nix b/pkgs/applications/misc/remnote/default.nix
> @@ -1,19 +1,47 @@
> [...]
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    install ${appexec}/bin/remnote-${version} $out/bin/remnote
> +    mkdir -p $out/share/applications
> +    install -D "${desktopItem}/share/applications/"* -t $out/share/applications/
> +    mkdir -p $out/share/pixmaps
> +    install ${icon} $out/share/pixmaps/remnote.png
> +    runHook postInstall

Many thanks for the extremely detailed feedback. Much appreciated! I have adopted all suggested changes into 1 new commit.
