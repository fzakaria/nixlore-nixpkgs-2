From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] macvim: 8.2.3455 -> 178
Date: Sat, 02 Mar 2024 01:52:44 +0000
Message-ID: <260094.rc1509813533@nixpkgs.nixlore.dev>
In-Reply-To: <260094.rc1477141303@nixpkgs.nixlore.dev>
References: <260094@nixpkgs.nixlore.dev> <260094.rc1477141303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260094#discussion_r1509813533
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

At the time this PR was written, `python3` evaluated to `python310` instead. And `ruby` still evaluates to `ruby_3_1`. I'm open to changing this to just `python3` as MacVim documents compatibility with "Python3 3.9 or above", but the ruby support is documented as "Ruby 3.2" so we should match that.
