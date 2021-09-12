From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svtplay-dl: 4.2 -> 4.3
Date: Sun, 12 Sep 2021 14:39:56 +0000
Message-ID: <137532.rc706847842@nixpkgs.nixlore.dev>
In-Reply-To: <137532.rc706846531@nixpkgs.nixlore.dev>
References: <137532@nixpkgs.nixlore.dev> <137532.rc706846531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137532#discussion_r706847842
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/svtplay-dl/default.nix b/pkgs/tools/misc/svtplay-dl/default.nix
> @@ -4,21 +4,22 @@
> [...]
>      rev = version;
> -    sha256 = "1bsinf2r07g8c03mcw4gprl92wmysyaa81s8wyck0c6wdq3hcsnp";
> +    sha256 = "04gmiqg6mq96fw4v1v6947i216fsf0vcnjp3ya8bbii5na91y1aa";
>    };
>  
>    pythonPaths = [ cryptography pyyaml requests ];
> -  buildInputs = [ python perl mock python-dateutil setuptools ] ++ pythonPaths;
> +  buildInputs = [ python perl mock requests-mock python-dateutil setuptools ] ++ pythonPaths;

`checkInputs` also work, doesn't make much difference in this case. It'll end up a run-time dependency regardless. In any case, moved mock and requests-mock to `checkInputs` since it definitely makes more semantic sense.
