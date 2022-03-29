From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracee: init at 0.7.0
Date: Tue, 29 Mar 2022 22:00:07 +0000
Message-ID: <163477.rc837944878@nixpkgs.nixlore.dev>
In-Reply-To: <163477.rc837943464@nixpkgs.nixlore.dev>
References: <163477@nixpkgs.nixlore.dev> <163477.rc837943464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163477#discussion_r837944878
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tracee/default.nix b/pkgs/tools/security/tracee/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +
> +    mkdir path
> +    export PATH="$PATH:$PWD/path"
> +
> +    # the Makefile checks for git but we don't actually need it
> +    touch ./path/git; chmod +x ./path/git
> +
> +    make CMD_CLANG_BPF=clang-bpf VERSION=v${version}

Is there a better way to get all the default stdenv make stuff for buildGoModule or will I have to add all of it by hand?
