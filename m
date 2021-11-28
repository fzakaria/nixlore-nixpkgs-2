From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] concatTextFile: init
Date: Sun, 28 Nov 2021 17:10:56 +0000
Message-ID: <147690.rc757925423@nixpkgs.nixlore.dev>
In-Reply-To: <147690.patch.767d56e8347c@nixpkgs.nixlore.dev>
References: <147690@nixpkgs.nixlore.dev> <147690.patch.767d56e8347c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147690#discussion_r757925423
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -322,6 +322,71 @@ rec {
> [...]
> +    , destination ? ""   # relative path appended to $out eg "/bin/foo"
> +    , checkPhase ? ""    # syntax checks, e.g. for scripts
> +    , meta ? { }
> +    }:
> +    runCommandLocal name
> +      { inherit files executable checkPhase meta destination; }
> +      ''
> +        n=$out$destination

maybe rename this to `file` or similar, and note that this variable exists for `checkPhase` to use
