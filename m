From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.29.2 -> 0.30.0
Date: Tue, 19 Sep 2023 23:30:38 +0000
Message-ID: <256072.rc1330801571@nixpkgs.nixlore.dev>
In-Reply-To: <256072.rc1330609290@nixpkgs.nixlore.dev>
References: <256072@nixpkgs.nixlore.dev> <256072.rc1330609290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256072#discussion_r1330801571
X-GitHub-Login: kashw2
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

Didn't notice this first time around, was just trying to get Ofborg to run it to see if it would pass before heading to bed as I don't have access to a machine running that architecture.

I'd be happy to work on the required changes to move disabling tests out of `preCheck` and into `disabledTests` in the future. 

For now though, I've moved the disabled test to `preCheck` in https://github.com/NixOS/nixpkgs/pull/256072/commits/d9bd88aaf6c37a46a36f9bf090c72c26123fdcaf
