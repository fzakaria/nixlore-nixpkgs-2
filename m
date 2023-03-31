From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Fri, 31 Mar 2023 21:52:10 +0000
Message-ID: <222273.rc1154934205@nixpkgs.nixlore.dev>
In-Reply-To: <222273.rc1154232684@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev> <222273.rc1154232684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#discussion_r1154934205
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -0,0 +1,241 @@
> [...]
> +    + ''
> +      cd python/
> +    ''
> +    # Work around download_and_copy_ptxas()
> +    + ''
> +      dst_cuda="$PWD/triton/third_party/cuda/bin"
> +      mkdir -p "$dst_cuda"
> +      ln -s "${ptxas}" "$dst_cuda/"

Another thing is that this whole `preConfigure` is an ugly workaround, and I kind of hope to eliminate the need for it by the next release. If you still insist on inlining these comments, I'll concede, but I'll need some supporting arguments.

P.S. I marked the old comment as "resolved" so that there's only one place to track
