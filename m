From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdownloader2: init at 2.0
Date: Fri, 01 Oct 2021 07:47:34 +0000
Message-ID: <136998.rc720022361@nixpkgs.nixlore.dev>
In-Reply-To: <136998.patch.7d075d3b7df0@nixpkgs.nixlore.dev>
References: <136998@nixpkgs.nixlore.dev> <136998.patch.7d075d3b7df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136998#discussion_r720022361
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

personally, i am NOT happy with auto-updates. should be "default off, enable on demand"

also, should be [built from source](https://nixos.org/manual/nixpkgs/stable/#sec-language-java). there is a mirror at https://github.com/mirror/jdownloader
the [official repo](https://svn.jdownloader.org/projects/jd/) is password-protected 

~~that "source" contains 250 MByte build artifacts (`*.jar` files) and 50 MByte sources (`*.java` files in src/)
ideally, we would download only the src/ folder, like [github-downloader](https://github.com/Decad/github-downloader) (via [stackoverflow](https://stackoverflow.com/questions/7106012/download-a-single-folder-or-directory-from-a-github-repo))~~ wontfix
