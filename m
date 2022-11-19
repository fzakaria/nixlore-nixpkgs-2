From: "jmgilman" <jmgilman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trival-builders: add pre and post build hooks to runCommandWith
Date: Sat, 19 Nov 2022 04:28:16 +0000
Message-ID: <201844.rc1027032316@nixpkgs.nixlore.dev>
In-Reply-To: <201844.rc1027026148@nixpkgs.nixlore.dev>
References: <201844@nixpkgs.nixlore.dev> <201844.rc1027026148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201844#discussion_r1027032316
X-GitHub-Login: jmgilman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -76,9 +76,17 @@ rec {
> [...]
> +        runHook postBuild
> +      '';
> +    in
>      stdenv.mkDerivation ({
>        enableParallelBuilding = true;
> -      inherit buildCommand name;
> +      inherit name;
> +      buildCommand = buildCommand';

I applied your suggestions and was able to test it in the repl:

```
nix-repl> t = outputs.legacyPackages.x86_64-linux.runCommand "test" { postBuild = "echo 'test1' >> $out"; } "touch $out; echo 'test' >$out"
nix-repl> :b t
❯ cat /nix/store/ygakm6wkgr1758fqv2qw44grgqnqs06c-test
test
test1
```
