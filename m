From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trurl: 0.4 -> 0.6, add manpage, add passthru.tests.version
Date: Tue, 18 Apr 2023 02:16:05 +0000
Message-ID: <226699.rc1169419786@nixpkgs.nixlore.dev>
In-Reply-To: <226699.patch.215801b5f4f8@nixpkgs.nixlore.dev>
References: <226699@nixpkgs.nixlore.dev> <226699.patch.215801b5f4f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226699#discussion_r1169419786
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/trurl/default.nix b/pkgs/tools/networking/trurl/default.nix
> @@ -1,27 +1,40 @@
> [...]
> +  checkInputs = [ python3 ];
>    checkTarget = "test";
>  
> +  nativeBuildInputs = [ installShellFiles ];
> +  postInstall = ''
> +    # Remove wrong, hardcoded version in manpage
> +    # https://github.com/curl/trurl/commit/49601415f9fd59b146893c98e47cdd89ebfd070f
> +    substituteInPlace trurl.1 --replace "trurl 0.4" trurl

please move this to `postPatch`
