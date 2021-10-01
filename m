From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdownloader2: init at 2.0
Date: Fri, 01 Oct 2021 11:38:36 +0000
Message-ID: <136998.rc720173284@nixpkgs.nixlore.dev>
In-Reply-To: <136998.rc720022361@nixpkgs.nixlore.dev>
References: <136998@nixpkgs.nixlore.dev> <136998.rc720022361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136998#discussion_r720173284
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/jdownloader2/default.nix b/pkgs/applications/networking/jdownloader2/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    url = "https://jdownloader.org/_media/vote/trazo.png";
> +    sha256 = "3ebab992e7dd04ffcb6c30fee1a7e2b43f3537cb2b22124b30325d25bffdac29";
> +  };
> +
> +  wrapper = writeScript "jdownloader" ''
> +    #! ${stdenv.shell}
> +    PATH=${lib.makeBinPath [ jre coreutils ]}
> +    JDJAR=''${XDG_DATA_HOME:-$HOME/.local/share}/jdownloader/JDownloader.jar

> Here is an issue from the mirror about missing dependencies

the svn repos listed in https://jdownloader.org/knowledge/wiki/development/get-started are public, the issue is only a request to mirror these repos

> they use proprietary libraries, and I believe there are closed source parts as well

im afraid yes ... im trying to build from source with [headless eclipse](https://gnu-mcu-eclipse.github.io/advanced/headless-builds/), but at the end of the day, there will still be some binary blobs (`*.jar` files with closed source), so jdownloader has license `unfree`

&rarr; use containers for better security?

[pyload](https://github.com/pyload/pyload) is missing : /

```
$ nix-shell -p pyload 
error: pyload has been removed from nixpkgs, as it was unmaintained.
```
