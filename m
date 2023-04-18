From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trurl: 0.4 -> 0.6, add manpage, add passthru.tests.version
Date: Tue, 18 Apr 2023 14:22:20 +0000
Message-ID: <226699.rc1170118290@nixpkgs.nixlore.dev>
In-Reply-To: <226699.rc1169419632@nixpkgs.nixlore.dev>
References: <226699@nixpkgs.nixlore.dev> <226699.rc1169419632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226699#discussion_r1170118290
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/trurl/default.nix b/pkgs/tools/networking/trurl/default.nix
> @@ -1,27 +1,40 @@
> [...]
>    enableParallelBuilding = true;
>  
> +  preBuild = ''
> +    # Fix up version number
> +    substituteInPlace version.h --replace 0.4 0.5
> +  '';
> +
>    buildInputs = [ curl ];

https://github.com/curl/trurl/commit/a7f9ca9c42c2cf29cc84becb38b56082898868d4 switches to using `curl-config`, which should be in `nativeBuildInputs`, you can check this with `strictDeps = true`
