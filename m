From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] concatTextFile: init
Date: Sun, 28 Nov 2021 17:01:47 +0000
Message-ID: <147690.rc757924297@nixpkgs.nixlore.dev>
In-Reply-To: <147690.patch.767d56e8347c@nixpkgs.nixlore.dev>
References: <147690@nixpkgs.nixlore.dev> <147690.patch.767d56e8347c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147690#discussion_r757924297
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -322,6 +322,71 @@ rec {
> [...]
> +    }:
> +    runCommandLocal name
> +      { inherit files executable checkPhase meta destination; }
> +      ''
> +        n=$out$destination
> +        mkdir -p "$(dirname "$n")"
> +        cat $files > "$n"
> +        touch "$n"

is this necessary? the redirect will create the file anyway, and file times are erased in the store
