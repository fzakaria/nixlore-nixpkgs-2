From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] roc-toolkit: init at master
Date: Thu, 30 Sep 2021 12:12:39 +0000
Message-ID: <139054.rc719342845@nixpkgs.nixlore.dev>
In-Reply-To: <139054.patch.474e148261ee@nixpkgs.nixlore.dev>
References: <139054@nixpkgs.nixlore.dev> <139054.patch.474e148261ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139054#discussion_r719342845
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openfec/default.nix b/pkgs/development/libraries/openfec/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +      ../bin/Release/simple_server \
> +      ../bin/Release/test_code_params \
> +      ../bin/Release/test_create_instance \
> +      ../bin/Release/test_encoder_instance \
> +      $out/bin
> +    cp -d ../bin/Release/libopenfec.so \
> +      ../bin/Release/libopenfec.so.1 \
> +      ../bin/Release/libopenfec.so.1.4.2 \

replace `.so` with `stdenv.hostPlatform.extensions.sharedLibrary` should be able to fix the darwin build issue
