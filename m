From: "suominen" <suominen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colorless: init at 109
Date: Mon, 16 Jan 2023 09:04:36 +0000
Message-ID: <210866.rc1070985481@nixpkgs.nixlore.dev>
In-Reply-To: <210866.rc1070941614@nixpkgs.nixlore.dev>
References: <210866@nixpkgs.nixlore.dev> <210866.rc1070941614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210866#discussion_r1070985481
X-GitHub-Login: suominen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/colorless/default.nix b/pkgs/tools/misc/colorless/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  preInstall = ''
> +    mkdir -p $out/bin $out/share/man/man1
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/share/doc/colorless
> +    install -Dm644 -t $out/share/doc/colorless LICENSE README.md
> +  '';

Traditionally I've had `make install` only install the functional parts of the software.

With binary packages it is convenient and useful to include additional content from the software distribution, but I've always felt that it is up to the packaging system to choose what is appropriate for each one of them.  However, you raise a good point, considering that packaging systems and binary packages are probably the most common distribution channels nowadays.  As a software author and maintainer, I should probably exercise more control over what is and/or should be included in binary packages.

I will take this under consideration for the next release of `colorless` as well as other software packages I maintain.
