From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [staging-next] wip: gst_all_1.*: fix builds
Date: Sun, 06 Feb 2022 18:34:07 +0000
Message-ID: <158280.rc800217314@nixpkgs.nixlore.dev>
In-Reply-To: <158280.rc800216461@nixpkgs.nixlore.dev>
References: <158280@nixpkgs.nixlore.dev> <158280.rc800216461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158280#discussion_r800217314
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/abseil-cpp/default.nix b/pkgs/development/libraries/abseil-cpp/default.nix
> @@ -9,24 +9,15 @@
> [...]
> -    sha256 = "0g9rbhk3mwjdfxk7cscd04vm8fphd5flz9yykpgvyy1nwa34zk3x";
> +    sha256 = "sha256-sSXT6D4JSrk3dA7kVaxfKkzOMBpqXQb0WbMYWG+nGwk=";
>    };
>  
> -  patches = [
> -    # Use CMAKE_INSTALL_FULL_{LIBDIR,INCLUDEDIR}
> -    # https://github.com/abseil/abseil-cpp/pull/963
> -    (fetchpatch {

found it,
```
error: builder for '/nix/store/yjssm66bj004hhviri4akwc7gxwj3qcq-tensorflow-lite-2.5.0.drv' failed with exit code 2;
...
       > cordz_info.cc:(.text.unlikely+0x31): undefined reference to `absl::lts_20211102::Mutex::~Mutex()'
       > collect2: error: ld returned 1 exit status
