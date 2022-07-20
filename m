From: "booniepepper" <booniepepper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findup: init at 1.0
Date: Wed, 20 Jul 2022 18:32:17 +0000
Message-ID: <154860.rc925938914@nixpkgs.nixlore.dev>
In-Reply-To: <154860.rc925576033@nixpkgs.nixlore.dev>
References: <154860@nixpkgs.nixlore.dev> <154860.rc925576033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154860#discussion_r925938914
X-GitHub-Login: booniepepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/findup/default.nix b/pkgs/tools/misc/findup/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    zig build -Drelease-safe -Dcpu=baseline --prefix $out
> +    runHook postInstall
> +  '';
> +
> +  passthru.tests.version = testVersion { package = findup; };

I see, thank you!
