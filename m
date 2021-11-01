From: "dguenther" <dguenther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 3.9.0 -> 3.12.0
Date: Mon, 01 Nov 2021 06:24:26 +0000
Message-ID: <143930.rc739981056@nixpkgs.nixlore.dev>
In-Reply-To: <143930.rc739883454@nixpkgs.nixlore.dev>
References: <143930@nixpkgs.nixlore.dev> <143930.rc739883454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143930#discussion_r739981056
X-GitHub-Login: dguenther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -43,12 +43,43 @@ in stdenv.mkDerivation rec {
> [...]
>    yarnCache = stdenv.mkDerivation {
>      name = "${pname}-${version}-${system}-yarn-cache";
>      inherit src;
> -    nativeBuildInputs = [ yarn' git ];
> +    nativeBuildInputs = [ yarn' git cacert ];
>      buildPhase = ''
>        export HOME=$PWD
> +      export GIT_SSL_CAINFO="${cacert}/etc/ssl/certs/ca-bundle.crt"

Without this, the following error presents when running `nix-build -A code-server --pure`:

```
error Command failed.
Exit code: 128
Command: git
Arguments: ls-remote --tags --heads https://github.com/mjbvz/markdown-it-katex.git
Directory: /build/source
Output:
fatal: unable to access 'https://github.com/mjbvz/markdown-it-katex.git/': SSL certificate problem: unable to get local issuer certificate
```

Is there a better solution for this error?
