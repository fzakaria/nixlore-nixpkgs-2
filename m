From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Wed, 22 Feb 2023 07:38:11 +0000
Message-ID: <217585.rc1113937481@nixpkgs.nixlore.dev>
In-Reply-To: <217585.r1308661773@nixpkgs.nixlore.dev>
References: <217585@nixpkgs.nixlore.dev> <217585.r1308661773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217585#discussion_r1113937481
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/common.nix b/pkgs/development/libraries/tbb/common.nix
> @@ -0,0 +1,19 @@
> [...]
> +      threading expert. Intel TBB is not just a threads-replacement library. It
> +      represents a higher-level, task-based parallelism that abstracts platform
> +      details and threading mechanisms for scalability and performance.
> +    '';
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ thoughtpolice tmarkus ];
> +  };
> +}

I suggest just inlining `meta` to both files as is. It's not that much to copy. Especially that you have to change `broken` definition in one of them.
