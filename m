From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lfimg: init at 87b1f6b
Date: Thu, 24 Mar 2022 17:43:50 +0000
Message-ID: <165544.rc834571855@nixpkgs.nixlore.dev>
In-Reply-To: <165544.rc834419211@nixpkgs.nixlore.dev>
References: <165544@nixpkgs.nixlore.dev> <165544.rc834419211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165544#discussion_r834571855
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lfimg/default.nix b/pkgs/tools/misc/lfimg/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  dontBuild = true;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 lfrun $out/bin/lfrun

Thx for the review again @06kellyjac ! The fact is that it is working even without the patched preview and cleaner, but only with the chafa backend, I could not use ueberzug. I tested both on wayland and x11. I dont think it is necessary to have a patched preview and cleaner since they both should probably have access to the same PATH as the patched lfrun.
