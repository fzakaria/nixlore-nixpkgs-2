From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfp: init at 0.5.5
Date: Fri, 26 Nov 2021 22:56:02 +0000
Message-ID: <142772.rc757713093@nixpkgs.nixlore.dev>
In-Reply-To: <142772.patch.f640192affef@nixpkgs.nixlore.dev>
References: <142772@nixpkgs.nixlore.dev> <142772.patch.f640192affef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142772#discussion_r757713093
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zfp/default.nix b/pkgs/tools/compression/zfp/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    ++ lib.optional enablePython "-DBUILD_ZFPY=ON"
> +    ++ ([ "-DBUILD_UTILITIES=${if enableUtilities then "ON" else "OFF"}" ]);
> +
> +  preCheck = lib.optional targetPlatform.isDarwin ''
> +    export DYLD_LIBRARY_PATH="$out/lib:$DYLD_LIBRARY_PATH"
> +  '';
> +
> +  doCheck = true;

I believe doCheck = true is the default?
