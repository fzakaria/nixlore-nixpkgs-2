From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hostmux: init at 1.4.0
Date: Sun, 06 Aug 2023 02:43:33 +0000
Message-ID: <247328.rc1285144944@nixpkgs.nixlore.dev>
In-Reply-To: <247328.patch.3e6408a569d3@nixpkgs.nixlore.dev>
References: <247328@nixpkgs.nixlore.dev> <247328.patch.3e6408a569d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247328#discussion_r1285144944
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hostmux/default.nix b/pkgs/tools/misc/hostmux/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "0h1wcbzlckjzg0y2lljf840kxvqzv5c6snn5bcbcpp0lbd07plx1";
> +  };
> +
> +  installPhase = ''
> +    install -Dm755 hostmux $out/bin/hostmux
> +    installManPage man/hostmux.1
> +    installShellCompletion --zsh zsh-completion/_hostmux
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    
    install -Dm755 hostmux $out/bin/hostmux
    installManPage man/hostmux.1
    installShellCompletion --zsh zsh-completion/_hostmux

    runHook postInstall
  '';
```
