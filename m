From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findup: init at 1.0
Date: Wed, 20 Jul 2022 12:59:03 +0000
Message-ID: <154860.rc925576033@nixpkgs.nixlore.dev>
In-Reply-To: <154860.patch.f78e768d4971@nixpkgs.nixlore.dev>
References: <154860@nixpkgs.nixlore.dev> <154860.patch.f78e768d4971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154860#discussion_r925576033
X-GitHub-Login: applePrincess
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

aliases (in general) are not allowed in nixpkgs. `testVersion` is an alias of `testers.testVersion`.

so change it to testers.testVersion.
