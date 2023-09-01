From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.paddleocr: init at 2.7.0.1
Date: Fri, 01 Sep 2023 10:51:10 +0000
Message-ID: <251211.rc1312879137@nixpkgs.nixlore.dev>
In-Reply-To: <251211.rc1311030702@nixpkgs.nixlore.dev>
References: <251211@nixpkgs.nixlore.dev> <251211.rc1311030702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251211#discussion_r1312879137
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddleocr/default.nix b/pkgs/development/python-modules/paddleocr/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +    description = "Multilingual OCR toolkits based on PaddlePaddle";
> +    longDescription = ''
> +      PaddleOCR aims to create multilingual, awesome, leading, and practical OCR
> +      tools that help users train better models and apply them into practice.
> +    '';
> +    changelog = "https://github.com/PaddlePaddle/PaddleOCR/releases/tag/v${version}";
> +    maintainers = with maintainers; [ happysalada ];
> +    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];

So here is the very weird thing.
no aarch64-linux is a paddlepaddle restriction. But not adding this platforms limitation here, ofborg tries to evaluate paddlepaddle for aarch64-linux, this was the reason for the ofborg failure in the original PR. That's why I've added this limit here.
I'm going to merge this so we can have broader experiments, but if you ever have ideas about how to prevent the ofborg failure, I'm happy to try them.
