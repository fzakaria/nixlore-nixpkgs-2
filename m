From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] concatTextFile: init
Date: Sun, 28 Nov 2021 20:12:10 +0000
Message-ID: <147690.rc757945039@nixpkgs.nixlore.dev>
In-Reply-To: <147690.patch.767d56e8347c@nixpkgs.nixlore.dev>
References: <147690@nixpkgs.nixlore.dev> <147690.patch.767d56e8347c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147690#discussion_r757945039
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

```suggestion
        file=$out/${destination:-$name}
```

This is better because it makes this work:

```
runCommand "test" {} ''
cp ${concatText "foo.bar" []} .
mkdir -p $out
mv foo.bar $out/
''
```

Please add it as a test case; see `pkgs/tests/trivial-builders.nix`.
