From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] concatTextFile: init
Date: Sun, 28 Nov 2021 20:24:52 +0000
Message-ID: <147690.rc757946450@nixpkgs.nixlore.dev>
In-Reply-To: <147690.rc757945039@nixpkgs.nixlore.dev>
References: <147690@nixpkgs.nixlore.dev> <147690.rc757945039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147690#discussion_r757946450
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -322,6 +322,67 @@ rec {
> [...]
> +    , destination ? ""   # relative path appended to $out eg "/bin/foo"
> +    , checkPhase ? ""    # syntax checks, e.g. for scripts
> +    , meta ? { }
> +    }:
> +    runCommandLocal name
> +      { inherit files executable checkPhase meta destination; }
> +      ''
> +        file=$out$destination

Sorry, this is only feasible after #119942, so you can set `outPath` correctly. Carry on, we'll improve it later. Please do add a simpler test though.
