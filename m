From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] secretive: init at 2.3.0
Date: Wed, 10 May 2023 09:59:02 +0000
Message-ID: <231030.rc1189668978@nixpkgs.nixlore.dev>
In-Reply-To: <231030.patch.c223224566e2@nixpkgs.nixlore.dev>
References: <231030@nixpkgs.nixlore.dev> <231030.patch.c223224566e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231030#discussion_r1189668978
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/secretive/default.nix b/pkgs/os-specific/darwin/secretive/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    makeWrapper $out/Applications/Secretive.app/Contents/MacOS/Secretive $out/bin/Secretive
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru = {
> +    tests.codesign = testers.testDarwinCodesign {
> +      package = secretive;

not sure if this should use finalAttrs instead
