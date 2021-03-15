From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: allow $out reference again
Date: Mon, 15 Mar 2021 01:59:51 +0000
Message-ID: <116366.rc594005275@nixpkgs.nixlore.dev>
In-Reply-To: <116366.patch.b45c06fde8b5@nixpkgs.nixlore.dev>
References: <116366@nixpkgs.nixlore.dev> <116366.patch.b45c06fde8b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116366#discussion_r594005275
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -330,6 +330,7 @@ in with passthru; stdenv.mkDerivation {
>    postInstall = let
>      # References *not* to nuke from (sys)config files
>      keep-references = concatMapStringsSep " " (val: "-e ${val}") ([
> +      "${placeholder "out"}"

```suggestion
      (placeholder "out")
```

The result for placeholder is already a string.
