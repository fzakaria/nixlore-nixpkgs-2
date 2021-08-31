From: "musfay" <musfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: install missing tools
Date: Tue, 31 Aug 2021 21:52:58 +0000
Message-ID: <136174.rc699698973@nixpkgs.nixlore.dev>
In-Reply-To: <136174.rc699691942@nixpkgs.nixlore.dev>
References: <136174@nixpkgs.nixlore.dev> <136174.rc699691942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136174#discussion_r699698973
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/android-tools/default.nix b/pkgs/tools/misc/android-tools/default.nix
> @@ -23,8 +27,13 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  postPatch = ''
> +    sed -i -E "0,/import api_pb2/ s//from google.protobuf import api_pb2/" vendor/avb/aftltool.py

I used `substituteInPlace` first but there is exact two `import api_pb2` and we only need to fix first one. Check [this line](https://android.googlesource.com/platform/external/avb/+/4749d5547d9f5f54b0407d82b5f52ea85c8f0d9c/aftltool.py#1497). `substituteInPlace` replaces both of them.
