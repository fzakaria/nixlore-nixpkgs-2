From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wizer: init at 1.4.0
Date: Tue, 02 Aug 2022 02:16:48 +0000
Message-ID: <184597.rc935053834@nixpkgs.nixlore.dev>
In-Reply-To: <184597.patch.2dc5ed7cdd7d@nixpkgs.nixlore.dev>
References: <184597@nixpkgs.nixlore.dev> <184597.patch.2dc5ed7cdd7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184597#discussion_r935053834
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wizer/default.nix b/pkgs/development/tools/wizer/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    export HOME=$(mktemp -d)
> +  '';
> +
> +  meta = with lib; {
> +    description = "The WebAssembly pre-initializer";
> +    homepage = "https://github.com/bytecodealliance/wizer";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ lucperkins ];

Let's just mark it as broken on `x86_64-darwin` for now, to not block this.

```suggestion
    maintainers = with maintainers; [ lucperkins ];
    broken = stdenv.isx86_64 && stdenv.isDarwin;
```
