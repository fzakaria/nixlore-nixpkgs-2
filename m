From: "oppiliappan" <oppiliappan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sysz: init at 1.2.2
Date: Sun, 19 Sep 2021 10:24:56 +0000
Message-ID: <138507.rc711721292@nixpkgs.nixlore.dev>
In-Reply-To: <138507.patch.35b3dce8f593@nixpkgs.nixlore.dev>
References: <138507@nixpkgs.nixlore.dev> <138507.patch.35b3dce8f593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138507#discussion_r711721292
X-GitHub-Login: oppiliappan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sysz/default.nix b/pkgs/tools/misc/sysz/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  build = "
> +    make all
> +  ";
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp sysz $out/bin

```suggestion
    install -Dm755 -t $out/bin sysz
```
