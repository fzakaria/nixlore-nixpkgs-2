From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uiua: 0.0.16 -> 0.0.17
Date: Sun, 08 Oct 2023 16:59:26 +0000
Message-ID: <259677.rc1349746642@nixpkgs.nixlore.dev>
In-Reply-To: <259677.rc1349652397@nixpkgs.nixlore.dev>
References: <259677@nixpkgs.nixlore.dev> <259677.rc1349652397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259677#discussion_r1349746642
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ui/uiua/package.nix b/pkgs/by-name/ui/uiua/package.nix
> @@ -37,6 +41,13 @@ rustPlatform.buildRustPackage rec {
>  
>    buildFeatures = lib.optional audioSupport "audio";
>  
> +  passthru.tests.run = runCommand "uiua-test-run" {nativeBuildInputs = [uiua];} ''
> +    uiua init;
> +    a=$(uiua run main.ua);
> +    [[ $a == '"Hello, World!"' ]];

ohh, I see, I had tunnelvision just making a test, doing it with the diff is much nicer!
