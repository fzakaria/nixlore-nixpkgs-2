From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmid: init at 1.7.5
Date: Sun, 24 Oct 2021 23:05:55 +0000
Message-ID: <141659.rc735183879@nixpkgs.nixlore.dev>
In-Reply-To: <141659.patch.aa52a861a0d6@nixpkgs.nixlore.dev>
References: <141659@nixpkgs.nixlore.dev> <141659.patch.aa52a861a0d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141659#discussion_r735183879
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gemini/gmid/default.nix b/pkgs/servers/gemini/gmid/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  nativeBuildInputs = [ bison ];
> +
> +  buildInputs = [ libressl libevent ];
> +
> +  configurePhase = ''
> +    ./configure PREFIX=$out
> +  '';

```suggestion
  configurePhase = ''
    runHook preConfigure
    ./configure PREFIX=$out
    runHook postConfigure
  '';
```
