From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdownloader2: init at 2.0
Date: Fri, 01 Oct 2021 16:52:44 +0000
Message-ID: <136998.rc720400147@nixpkgs.nixlore.dev>
In-Reply-To: <136998.rc720022361@nixpkgs.nixlore.dev>
References: <136998@nixpkgs.nixlore.dev> <136998.rc720022361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136998#discussion_r720400147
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

> → use containers for better security?

https://github.com/mviereck/x11docker ([via](https://unix.stackexchange.com/a/421523/295986))
