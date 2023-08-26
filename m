From: "n3oney" <n3oney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy: fix ui commit hash
Date: Sat, 26 Aug 2023 13:38:11 +0000
Message-ID: <250396.rc1306439326@nixpkgs.nixlore.dev>
In-Reply-To: <250396.rc1306147136@nixpkgs.nixlore.dev>
References: <250396@nixpkgs.nixlore.dev> <250396.rc1306147136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250396#discussion_r1306439326
X-GitHub-Login: n3oney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/lemmy/ui.nix b/pkgs/servers/web-apps/lemmy/ui.nix
> @@ -62,6 +62,7 @@ mkYarnPackage {
>    buildPhase = ''
>      # Yarn writes cache directories etc to $HOME.
>      export HOME=$PWD/yarn_home
> +    export COMMIT_HASH=${src.rev}

```
error: builder for '/nix/store/f6nf4ljp1il7ah4ilfwbzla00mi4hylx-lemmy-ui.drv' failed with exit code 1;
       last 8 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/ixhd4ks8fw7jprbmr34g88r0phn79009-source
       > source root is source
       > patching sources
       > updateAutotoolsGnuConfigScriptsPhase
       > configuring
       > building
       > substitute(): ERROR: file 'package.json' does not exist
       For full logs, run 'nix log /nix/store/f6nf4ljp1il7ah4ilfwbzla00mi4hylx-lemmy-ui.drv'.
```
