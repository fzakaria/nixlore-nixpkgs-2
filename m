From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libhdhomerun: git -> 20200521
Date: Wed, 29 Jul 2020 09:21:26 +0000
Message-ID: <93671.rc462160886@nixpkgs.nixlore.dev>
In-Reply-To: <93671.patch.5a967b8bdbfd@nixpkgs.nixlore.dev>
References: <93671@nixpkgs.nixlore.dev> <93671.patch.5a967b8bdbfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93671#discussion_r462160886
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libhdhomerun/default.nix b/pkgs/development/libraries/libhdhomerun/default.nix
> @@ -1,12 +1,12 @@
> [...]
> +  version = "20200521";
>  
> -  src = fetchgit {
> -    url = "git://github.com/Silicondust/libhdhomerun.git";
> -    rev = "1efbcb2b87b17a82f2b3d873d1c9cc1c6a3a9b77";
> -    sha256 = "11iyrfs98xb50n9iqnwfphmmnn5w3mq2l9cjjpf8qp29cvs33cgy";
> +  src = fetchurl {
> +    url = "https://download.silicondust.com/hdhomerun/libhdhomerun_${version}.tgz";

```suggestion
    url = "https://download.silicondust.com/hdhomerun/libhdhomerun_${stdenv.lib.replaceStrings [ "-" ] [ ""] version}.tgz";
```
