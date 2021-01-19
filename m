From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unciv: init at 3.12.8
Date: Tue, 19 Jan 2021 18:52:56 +0000
Message-ID: <91123.rc560407838@nixpkgs.nixlore.dev>
In-Reply-To: <91123.rc559823349@nixpkgs.nixlore.dev>
References: <91123@nixpkgs.nixlore.dev> <91123.rc559823349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91123#discussion_r560407838
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/unciv/default.nix b/pkgs/games/unciv/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  version = "3.12.8";
> +
> +  src = fetchurl {
> +    url = "https://github.com/yairm210/Unciv/releases/download/${version}/Unciv.jar";
> +    sha256 = "178lasa6ahwg2s2hamm13yysg42qm13v6a9pgs6nm66np93nskc7";
> +  };
> +
> +  phases = "installPhase";

Even with doUnpack = false it complains:

```
building '/nix/store/kzydfc3k8va6swhgr5pbajbggijlyzz8-unciv-3.12.8.drv'...
unpacking sources
unpacking source archive /nix/store/xkimqn9978bpfy9bf0cnx0bk7blcygk1-Unciv.jar
do not know how to unpack source archive /nix/store/xkimqn9978bpfy9bf0cnx0bk7blcygk1-Unciv.jar
```

Check whole nixpkgs, no one single package has doUnpack = false; dunno why...
