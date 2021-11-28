From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] concatTextFile: init
Date: Sun, 28 Nov 2021 16:57:48 +0000
Message-ID: <147690.rc757923842@nixpkgs.nixlore.dev>
In-Reply-To: <147690.patch.767d56e8347c@nixpkgs.nixlore.dev>
References: <147690@nixpkgs.nixlore.dev> <147690.patch.767d56e8347c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147690#discussion_r757923842
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -322,6 +322,71 @@ rec {
> [...]
> +        n=$out$destination
> +        mkdir -p "$(dirname "$n")"
> +        cat $files > "$n"
> +        touch "$n"
> +
> +        eval "$checkPhase"
> +
> +        (test -n "$executable" && chmod +x "$n") || true

```suggestion
        ${optionalString executable ''
          chmod +x "$n"
        ''}
```
also means the `executable` inherit isn't needed any more
