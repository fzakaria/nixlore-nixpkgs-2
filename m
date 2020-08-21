From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm: compile with gcc9
Date: Fri, 21 Aug 2020 12:52:27 +0000
Message-ID: <95862.rc474676974@nixpkgs.nixlore.dev>
In-Reply-To: <95862.patch.1e66bf407b88@nixpkgs.nixlore.dev>
References: <95862@nixpkgs.nixlore.dev> <95862.patch.1e66bf407b88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95862#discussion_r474676974
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/helm/default.nix b/pkgs/applications/audio/helm/default.nix
> @@ -20,8 +31,17 @@
> [...]
> +      sha256 = "1i2289srcfz17c3zzab6f51aznzdj62kk53l4afr32bkjh9s4ixk";
> +    })
> +  ];
> +
>    patchPhase = ''
>      sed -i 's|usr/||g' Makefile
> +    patchPhase
>    '';

That doesn't make any sense and I'm surprised it didn't cause infinite recursion. How about:

```suggestion
  prePatch = ''
    sed -i 's|usr/||g' Makefile
  '';
```
