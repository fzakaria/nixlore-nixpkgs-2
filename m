From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] concatTextFile: init
Date: Sun, 28 Nov 2021 17:10:22 +0000
Message-ID: <147690.rc757925367@nixpkgs.nixlore.dev>
In-Reply-To: <147690.patch.767d56e8347c@nixpkgs.nixlore.dev>
References: <147690@nixpkgs.nixlore.dev> <147690.patch.767d56e8347c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147690#discussion_r757925367
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -322,6 +322,71 @@ rec {
> [...]
> +   *   destination = "/bin/my-file";
> +   * }
> +   */
> +  concatTextFile =
> +    { name # the name of the derivation
> +    , files
> +    , executable ? false # run chmod +x ?
> +    , destination ? ""   # relative path appended to $out eg "/bin/foo"

the example path is not relative. not sure whether it'd be better to expect absolute paths or relative paths, but would prefer relative paths (even though it requires adding a `/` when concatenating). relative paths don't give the impression that `destination` could be a valid absolute path in the generated system.
