From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qperf: init at 0.4.11
Date: Wed, 05 Oct 2022 20:55:06 +0000
Message-ID: <194449.rc988345548@nixpkgs.nixlore.dev>
In-Reply-To: <194449.patch.396cf40f8e28@nixpkgs.nixlore.dev>
References: <194449@nixpkgs.nixlore.dev> <194449.patch.396cf40f8e28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194449#discussion_r988345548
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/qperf/default.nix b/pkgs/os-specific/linux/qperf/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  postUnpack =  ''
> +    patchShebangs .
> +  '';
> +
> +  configurePhase = ''
> +    ./autogen.sh
> +    ./configure --prefix=$out
> +  '';

```suggestion
  configurePhase = ''
    runHook preConfigure
  
    ./autogen.sh
    ./configure --prefix=$out
    
    runHook postConfigure
  '';
```
