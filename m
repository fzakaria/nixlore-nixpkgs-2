From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiv2: fix security issues
Date: Thu, 03 Jun 2021 15:25:06 +0000
Message-ID: <122511.rc644890614@nixpkgs.nixlore.dev>
In-Reply-To: <122511.patch.81a83e705b7b@nixpkgs.nixlore.dev>
References: <122511@nixpkgs.nixlore.dev> <122511.patch.81a83e705b7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122511#discussion_r644890614
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/exiv2/CVE-2021-29470_2.patch b/pkgs/development/libraries/exiv2/CVE-2021-29470_2.patch
> @@ -0,0 +1,59 @@
> [...]
> +             Jp2BoxHeader* pSubBox = (Jp2BoxHeader*) (p+count) ;
> +
> +             // copy data.  pointer could be into a memory mapped file which we will decode!
> +diff --git a/src/jp2image.cpp.rej b/src/jp2image.cpp.rej
> +new file mode 100644
> +index 00000000..43699f20
> +--- /dev/null
> ++++ b/src/jp2image.cpp.rej

This probably shouldn't be here, should it?
