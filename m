From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.0.17 -> 0.1.7
Date: Fri, 20 Oct 2023 22:29:41 +0000
Message-ID: <257760.rc1367527926@nixpkgs.nixlore.dev>
In-Reply-To: <257760.patch.ea3a7c56fd07@nixpkgs.nixlore.dev>
References: <257760@nixpkgs.nixlore.dev> <257760.patch.ea3a7c56fd07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257760#discussion_r1367527926
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ollama/default.nix b/pkgs/tools/misc/ollama/default.nix
> @@ -1,35 +1,46 @@
> [...]
> +    ./gin-no-modeset.patch
> +
> +    # replace the call to the bundled llama-cpp-server with the one in the llama-cpp package
> +    ./set-llamacpp-path.patch
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace llm/llama.go --replace "@llama-cpp-server@" "${llama-cpp}/bin/llama-cpp-server"

Could you use `--subst-var`?
