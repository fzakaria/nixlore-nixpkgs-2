From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] public-inbox: 1.8.0 -> 1.9.0
Date: Sun, 04 Jun 2023 11:31:59 +0000
Message-ID: <207879.rc1216587341@nixpkgs.nixlore.dev>
In-Reply-To: <207879.patch.cb935ee1b3b5@nixpkgs.nixlore.dev>
References: <207879@nixpkgs.nixlore.dev> <207879.patch.cb935ee1b3b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207879#discussion_r1216587341
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/public-inbox/default.nix b/pkgs/servers/mail/public-inbox/default.nix
> @@ -117,20 +134,25 @@ buildPerlPackage rec {
> [...]
>      LinuxInotify2
>    ];
>    preCheck = ''
>      perl certs/create-certs.perl
>      export TEST_LEI_ERR_LOUD=1
>      export HOME="$NIX_BUILD_TOP"/home
> +    export TMPDIR="$NIX_BUILD_TOP"/tmp
> +    export XDG_RUNTIME_DIR=$TMPDIR

This doesn't seem to do anything:

```
make: TMPDIR value /build/tmp: No such file or directory
make: using default temporary directory '/tmp'
```
