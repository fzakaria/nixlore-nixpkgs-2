From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airwindows: init at unstable-2022-01-29
Date: Sun, 30 Jan 2022 01:03:06 +0000
Message-ID: <123954.rc795111376@nixpkgs.nixlore.dev>
In-Reply-To: <123954.rc795106521@nixpkgs.nixlore.dev>
References: <123954@nixpkgs.nixlore.dev> <123954.rc795106521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123954#discussion_r795111376
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/airwindows/default.nix b/pkgs/applications/audio/airwindows/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +
> +  postPatch = ''
> +    cd plugins/LinuxVST
> +    mkdir -p include/vstsdk
> +    cp -r ${airwindows-ports}/include/vstsdk/CMakeLists.txt include/vstsdk/
> +    cp -r ${vst-sdk}/pluginterfaces include/vstsdk/pluginterfaces
> +    cp -r ${vst-sdk}/public.sdk/source/vst2.x/* include/vstsdk/

Wen I do ``ln -s`` instead of ``cp -r``, I get ``chmod: cannot operate on dangling symlink 'include/vstsdk/pluginterfaces'``.
