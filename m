From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirakurun: build with yarn2nix
Date: Sun, 12 Sep 2021 16:09:48 +0000
Message-ID: <136794.rc706859137@nixpkgs.nixlore.dev>
In-Reply-To: <136794.rc706667898@nixpkgs.nixlore.dev>
References: <136794@nixpkgs.nixlore.dev> <136794.rc706667898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136794#discussion_r706859137
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mirakurun/default.nix b/pkgs/applications/video/mirakurun/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +      pname
> +      version
> +      common-updater-scripts
> +      genericUpdater
> +      writers
> +      jq
> +      yarn
> +      yarn2nix;

Do you mean the arguments to `import ./update.nix`? Since those are required arguments, Nix will refuse to evaluate `updateScript` if I remove them.

```console
❯ nix build '.#mirakurun.updateScript'
warning: Git tree '/Users/midchildan/Documents/src/repos/github.com/NixOS/nixpkgs' is dirty
error: anonymous function at /nix/store/w1hysjffab2j9zwnp48vdmd8fvn8mc30-source/pkgs/applications/video/mirakurun/update.nix:1:1 called without required argument 'pname'

       at /nix/store/w1hysjffab2j9zwnp48vdmd8fvn8mc30-source/pkgs/applications/video/mirakurun/default.nix:77:27:

           76|
           77|   passthru.updateScript = import ./update.nix { };
             |                           ^
           78|
```
