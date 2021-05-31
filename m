From: "musfay" <musfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: init at 31.0.0p1
Date: Mon, 31 May 2021 17:33:16 +0000
Message-ID: <124992.rc642614028@nixpkgs.nixlore.dev>
In-Reply-To: <124992.rc642148843@nixpkgs.nixlore.dev>
References: <124992@nixpkgs.nixlore.dev> <124992.rc642148843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124992#discussion_r642614028
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/android-tools/default.nix b/pkgs/tools/misc/android-tools/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, protobuf, zlib, gtest, brotli, lz4, zstd, libusb1, pcre2
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "android-tools";
> +  version = "31.0.0p1";
> +
> +  src = fetchurl {

We can declare the source files but there is 13-14 repos and lots of files all aroud the tree. Leaving the tracking job to CPack would be much easier. I don't agree tarballs are opaque as you can reproduce them. We can create our tarballs or vendorize CPack output in a repository.
