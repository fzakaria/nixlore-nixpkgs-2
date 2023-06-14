From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] degrib: init at 2.25
Date: Wed, 14 Jun 2023 14:41:42 +0000
Message-ID: <237714.rc1229735864@nixpkgs.nixlore.dev>
In-Reply-To: <237714.rc1229520886@nixpkgs.nixlore.dev>
References: <237714@nixpkgs.nixlore.dev> <237714.rc1229520886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237714#discussion_r1229735864
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/degrib/default.nix b/pkgs/applications/science/misc/degrib/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  version = "2.25";
> +
> +  src = fetchTarball {
> +    url = "https://lamp.mdl.nws.noaa.gov/lamp/Data/degrib/download/archive/degrib-20200921.tar.gz";
> +    sha256 = "1md33zbp3bs85d0v2i77zyq4clabhzqpwg17jy9rnyn40dc1kjc7";
> +  };
> +
> +  buildInputs = [

I do not believe so, this program relies on the tcl header files to build. Putting tcl into nativeBuildInputs results in:
```
       > tclstart.c:27:10: fatal error: tk.h: No such file or directory
       >    27 | #include <tk.h>
       >       |          ^~~~~~
```
