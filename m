From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rstudio 2023 09 0 463
Date: Mon, 18 Sep 2023 06:09:04 +0000
Message-ID: <252047.rc1328277601@nixpkgs.nixlore.dev>
In-Reply-To: <252047.rc1326634457@nixpkgs.nixlore.dev>
References: <252047@nixpkgs.nixlore.dev> <252047.rc1326634457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252047#discussion_r1328277601
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -61,17 +67,24 @@ let
> [...]
> +    sha256 = "sha256-ZpqOxwpqrFqwaR+SkEki9aZhTzsRLh9Rd1tYCC9uukk=";
>    };
>  
>    panmirrorModules = mkYarnModules rec {
>      inherit pname version;
>      packageJSON = ./package.json;
> -    yarnLock = "${src}/src/gwt/panmirror/src/editor/yarn.lock";
> +    yarnLock = ./yarn.lock;

I think this whole panmirror bit is broken. The modules is now part of the `quarto` source and in principle the following should work:

```
  panmirrorModules = mkYarnModules rec {
    pname = "panmirror";
    version = "dev";
    packageJSON = "${quartoSrc}/apps/panmirror/package.json";
    yarnLock = "${quartoSrc}/yarn.lock";
    offlineCache = fetchYarnDeps {
      inherit yarnLock;
      hash = "sha256-dykyuVoMyz0aTZkXmspfPL9yMPGJQYGGZ+Y8MMM3cpQ=";
    };
  };
```

It doesn't though, fails because it can't find the `editor` module which is also part of the quarto source. I don't know enough about the yarn/node to progress much further at the moment.
