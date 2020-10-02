From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msglint: init at 1.04
Date: Fri, 02 Oct 2020 13:42:23 +0000
Message-ID: <99319.rc498829242@nixpkgs.nixlore.dev>
In-Reply-To: <99319.patch.0df0d506de2f@nixpkgs.nixlore.dev>
References: <99319@nixpkgs.nixlore.dev> <99319.patch.0df0d506de2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99319#discussion_r498829242
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/msglint/default.nix b/pkgs/applications/misc/msglint/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "1yasj6nijip3z86m526bsssd5vgqrx233azvpz1c0z564wngvzbm";
> +  };
> +
> +  patches = [ ./fixfree.patch ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp msglint $out/bin/msglint

I think this should work:

```suggestion
    runHook preInstall
    
    install msglint $out/bin/msglint
    
    runHook postInstall
```
