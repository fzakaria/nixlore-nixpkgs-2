From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add meta.mainProgram to writeCBin, add tests
Date: Wed, 26 Jul 2023 16:37:06 +0000
Message-ID: <245524.rc1275229371@nixpkgs.nixlore.dev>
In-Reply-To: <245524.rc1275194682@nixpkgs.nixlore.dev>
References: <245524@nixpkgs.nixlore.dev> <245524.rc1275194682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245524#discussion_r1275229371
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -242,7 +242,14 @@ rec {
> [...]
> -  writeScriptBin = name: text: writeTextFile {inherit name text; executable = true; destination = "/bin/${name}";};
> +  writeScriptBin = name: text: writeTextFile {
> +    inherit name text;
> +    executable = true;
> +    destination = "/bin/${name}";
> +    meta = {
> +      mainProgram = name;
> +    };

The explicit set is more easily extended in ways that cause slightly fewer merge conflicts, especially when a merge, `//` is added.
