From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Mon, 12 Apr 2021 11:24:46 +0000
Message-ID: <119132.rc611545026@nixpkgs.nixlore.dev>
In-Reply-To: <119132.rc611532535@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev> <119132.rc611532535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#discussion_r611545026
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mobilizon/package.json b/pkgs/servers/mobilizon/package.json
> @@ -0,0 +1,100 @@
> +{
> +  "name": "mobilizon",

It seems necessary for nixpkgs, unfortunately. This was brought to my attention by the ofborg eval failure, before theses changes `mkYarnPackage` would import the package.json from the Mobilizon source at evaluation time, parse the lock file to generate a `.nix` file and import that `.nix` file, also at evaluation time. This would cause some issues if the Mobilizon source derivation is not yet in the Nix store (which seemed to be the case for the ofborg failure), and the `.nix` gymnastic seems to also cause trouble (I assume because you also have to realize a derivation before you can import it).

I checked other Nix packages that use `mkYarnPackage` in nixpkgs, and all of them provide their own `package.json` copied from upstream, and their own pre-generated `yarn.nix` file.
