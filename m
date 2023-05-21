From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] didder: init at 1.2.0
Date: Sun, 21 May 2023 07:35:53 +0000
Message-ID: <226940.rc1199713296@nixpkgs.nixlore.dev>
In-Reply-To: <226940.patch.8eec5afb8cc3@nixpkgs.nixlore.dev>
References: <226940@nixpkgs.nixlore.dev> <226940.patch.8eec5afb8cc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226940#discussion_r1199713296
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/didder/default.nix b/pkgs/tools/graphics/didder/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  postBuild = ''
> +    make man
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/share/man/man1
> +    gzip -c didder.1 > $out/share/man/man1/didder.1.gz

```nix
postInstall = ''
  installManPage didder.1
``;
```
