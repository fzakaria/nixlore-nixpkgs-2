From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Wed, 12 Oct 2022 21:06:12 +0000
Message-ID: <177272.rc993895847@nixpkgs.nixlore.dev>
In-Reply-To: <177272.rc991942758@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.rc991942758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r993895847
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/test-overriding.nix b/pkgs/build-support/trivial-builders/test-overriding.nix
> @@ -91,7 +91,7 @@ let
>    # works at run time.
>    runTest = script:
>      let
> -      name = script.name or (builtins.baseNameOf script);
> +      name = script.name or (builtins.unsafeDiscardStringContext (builtins.baseNameOf script));

OK, let me explain how I can, and then we can discuss how to document the issue. 

Nix tries to keep track of dependencies (naturally). In particular, a derivation with builder code referring to some output path of another derivation should have at least a build-time dependency. Moreover, if only the hash+name is taken out of a string to slap together a full path later by concatenating storeDir, Nix wants to track this. So every string comes with provenance information, what derivation output paths have been mangled to produce this string.

For some reason (I am not sure it is an absolutely unavoidable restriction, but the current implementation has it) Nix does _not_ want derivation names to be tainted by the output paths of other derivations.

Here you discard context (i.e. provenance tracking), forgetting which derivation output paths were used to produce the string. Fortunately, it is even «honest» in the sense that you discard the path components where output paths matter anyway.
