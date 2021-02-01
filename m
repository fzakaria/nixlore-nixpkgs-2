From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmux-mem-cpu-load: init at 3.4.0
Date: Mon, 01 Feb 2021 21:07:15 +0000
Message-ID: <111609.rc568139779@nixpkgs.nixlore.dev>
In-Reply-To: <111609.patch.e0a08e98c0bc@nixpkgs.nixlore.dev>
References: <111609@nixpkgs.nixlore.dev> <111609.patch.e0a08e98c0bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111609#discussion_r568139779
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmux-mem-cpu-load/default.nix b/pkgs/tools/misc/tmux-mem-cpu-load/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  pname = "tmux-mem-cpu-load";
> +  version = "v3.4.0";
> +
> +  src = fetchgit {
> +    url = https://github.com/thewtex/tmux-mem-cpu-load.git;
> +    rev = "54fdf3c68c13f7a5fd1a1e998d801d0a24dd910a";
> +    sha256 = "1ybj513l4953jhayrzb47dlh4yv9bkvs0q1lfvky17v9fdkxgn2j";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "thewtex";
    repo = "tmux-mem-cpu-load";
    rev = "v${version}";
    sha256 = "1ybj513l4953jhayrzb47dlh4yv9bkvs0q1lfvky17v9fdkxgn2j";
  };
```

The hash probably changed. Please recalculate it.
Also unquoted URLs are deprecated.
