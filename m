From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.29.2 -> 0.30.0
Date: Tue, 19 Sep 2023 19:24:51 +0000
Message-ID: <256072.rc1330609290@nixpkgs.nixlore.dev>
In-Reply-To: <256072.patch.d13268ac8ae7@nixpkgs.nixlore.dev>
References: <256072@nixpkgs.nixlore.dev> <256072.patch.d13268ac8ae7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256072#discussion_r1330609290
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -225,6 +226,11 @@ buildPythonApplication rec {
>      runHook postInstall
>    '';
>  
> +  disabledTests = [
> +    # Assertion Error on x86_64-darwin
> +    "test_transfer_send"
> +  ];

Tests are already being disabled in `preCheck`, please move this there.

Alternatively, I prefer this format. But I'd want to see the check be conditional on darwin, and the checks from `preCheck` moved here maintaining their application to only specific systems. This is more work and will require more testing, so the simpler option is to just move this to the existing disable area in `preCheck`
