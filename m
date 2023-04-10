From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openai-whisper: 20230124 -> 20230314
Date: Mon, 10 Apr 2023 14:23:01 +0000
Message-ID: <225507.rc1161762902@nixpkgs.nixlore.dev>
In-Reply-To: <225507.rc1161736340@nixpkgs.nixlore.dev>
References: <225507@nixpkgs.nixlore.dev> <225507.rc1161736340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225507#discussion_r1161762902
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-whisper/default.nix b/pkgs/development/python-modules/openai-whisper/default.nix
> @@ -39,13 +45,30 @@ buildPythonPackage rec {
> [...]
> +    torch
> +  ] ++ lib.optionals (cudaSupport) [
> +    openai-triton
> +    torchWithCuda
>    ];
>  
> +  postPatch = ''
> +    sed -i 's/tiktoken==0.3.1/tiktoken>=0.3.1/' requirements.txt

Done!👍

> Ideally using `substituteInPlace`, so we get a log entry when it stops applying.
