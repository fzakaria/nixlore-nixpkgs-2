From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_efficient-compression-tool:_0.9.1_=E2=86=92_0.9?= =?utf-8?q?.4?=
Date: Fri, 03 Feb 2023 21:15:25 +0000
Message-ID: <212833.rc1096290489@nixpkgs.nixlore.dev>
In-Reply-To: <212833.patch.570548e3fb29@nixpkgs.nixlore.dev>
References: <212833@nixpkgs.nixlore.dev> <212833.patch.570548e3fb29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212833#discussion_r1096290489
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/efficient-compression-tool/default.nix b/pkgs/tools/compression/efficient-compression-tool/default.nix
> @@ -9,21 +9,21 @@
> [...]
> -    sha256 = "sha256-TSV5QXf6GuHAwQrde3Zo9MA1rtpAhtRg0UTzMkBnHB8=";
> +    sha256 = "sha256-ArjgEmA6vmJWgVmLvZ7wPdA0tdVrS9g8hz8hlNWsujU=";
>      fetchSubmodules = true;
>    };
>  
>    nativeBuildInputs = [ cmake nasm ];
>  
>    patches = [ ./use-nixpkgs-libpng.patch ];

```suggestion
  patches = [
    ./use-nixpkgs-libpng.patch
    (fetchpatch {
      url = "https://github.com/fhanau/Efficient-Compression-Tool/commit/65bbf075cf3e913d12773782801a787f764660e2.patch";
      hash = "sha256-HWHI+oxwSlUmvt/wZcUDFzuIvOzzUK4hmmy8dkHoikU=";
    })
  ];
```
