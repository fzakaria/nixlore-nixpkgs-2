From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p4: init at 2020.1.1991450
Date: Thu, 20 Aug 2020 20:44:08 +0000
Message-ID: <95103.rc474261616@nixpkgs.nixlore.dev>
In-Reply-To: <95103.patch.4e9bc8fd24d9@nixpkgs.nixlore.dev>
References: <95103@nixpkgs.nixlore.dev> <95103.patch.4e9bc8fd24d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95103#discussion_r474261616
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/p4/default.nix b/pkgs/applications/version-management/p4/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchurl {
> +    url = "https://cdist2.perforce.com/perforce/r20.1/bin.linux26x86_64/helix-core-server.tgz";
> +    sha256 = "0nhcxhwx3scx6vf7i2bc8j0b1l57lmq9bfy1cfbfbqasd3an721k";
> +  };
> +
> +  # Work around the "unpacker appears to have produced no directories"
> +  # case that happens when the archive doesn't have a subdirectory.
> +  setSourceRoot = "sourceRoot=`pwd`";

How about
```nix
sourceRoot = ".";
```
?
