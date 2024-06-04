From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macvim: 8.2.3455 -> 178
Date: Tue, 04 Jun 2024 03:57:54 +0000
Message-ID: <260094.rc1625308113@nixpkgs.nixlore.dev>
In-Reply-To: <260094.rc1477141303@nixpkgs.nixlore.dev>
References: <260094@nixpkgs.nixlore.dev> <260094.rc1477141303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260094#discussion_r1625308113
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
> @@ -6,14 +6,24 @@
> [...]
>  }:
>  
> +# Try to match MacVim's documented script interface compatibility
> +let
> +  # Perl 5.30 - closest we get is 5.36. 5.38 is currently failing
> +  perl = perl536;
> +  # Python3 3.9 or above - the binary release builds against 3.11 so we will too
> +  python3 = python311;

I've removed the `python311` pin but left `ruby_3_2`.
