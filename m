From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scli: init at 0.6.1
Date: Sun, 23 May 2021 16:28:53 +0000
Message-ID: <122315.rc637570492@nixpkgs.nixlore.dev>
In-Reply-To: <122315.patch.20bb6ae50695@nixpkgs.nixlore.dev>
References: <122315@nixpkgs.nixlore.dev> <122315.patch.20bb6ae50695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122315#discussion_r637570492
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/scli/default.nix b/pkgs/applications/misc/scli/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    export XDG_CONFIG_HOME=$(mktemp -d)
> +    ./scli --help > /dev/null # don't spam nix-build log
> +    test $? == 0
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -m755 -D scli $out/bin/scli

The shebang at https://github.com/isamert/scli/blob/0c5de11edc8aaa7a9547d92376db0e0b8195836b/scli#L1 needs fixing.
