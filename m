From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovftool: init at 4.4.1
Date: Sun, 08 May 2022 20:07:17 +0000
Message-ID: <171862.rc867536338@nixpkgs.nixlore.dev>
In-Reply-To: <171862.rc867488699@nixpkgs.nixlore.dev>
References: <171862@nixpkgs.nixlore.dev> <171862.rc867488699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171862#discussion_r867536338
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/ovftool/default.nix b/pkgs/tools/virtualization/ovftool/default.nix
> @@ -0,0 +1,208 @@
> [...]
> +    (curl.override { openssl = libressl; })
> +    expat
> +    icu60
> +    xercesc
> +    zlib
> +  ];
> +
> +  nativeBuildInputs = [ nix patchelf autoPatchelfHook makeWrapper unzip ];

I've checked the process on how the AUR does the installation and didn't see anything similar to this step, plus the explanation/reasoning to apply it felt like something redundant (I might be proven wrong though), so I removed the `postUnpack` section and removed the `nix` on the build inputs.
