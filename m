From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tarsnapper: add meta
Date: Sun, 22 Aug 2021 19:00:54 +0000
Message-ID: <135242.rc693542949@nixpkgs.nixlore.dev>
In-Reply-To: <135242.patch.76a5135b8e2d@nixpkgs.nixlore.dev>
References: <135242@nixpkgs.nixlore.dev> <135242.patch.76a5135b8e2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135242#discussion_r693542949
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/tarsnapper/default.nix b/pkgs/tools/backup/tarsnapper/default.nix
> @@ -1,25 +1,44 @@
> [...]
> -
> -  patches = [ ./remove-argparse.patch ];
> +  patches = [
> +    # Remove standard module argparse from requirements
> +    ./remove-argparse.patch
> +  ];
>  
>    makeWrapperArgs = ["--prefix PATH : ${tarsnap}/bin"];

```suggestion
  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ tarsnap ]}" ];
```
