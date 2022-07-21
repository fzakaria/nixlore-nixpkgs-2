From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psipred: init at 4.0
Date: Thu, 21 Jul 2022 21:51:30 +0000
Message-ID: <182336.rc927130740@nixpkgs.nixlore.dev>
In-Reply-To: <182336.patch.bb4fc0f6a219@nixpkgs.nixlore.dev>
References: <182336@nixpkgs.nixlore.dev> <182336.patch.bb4fc0f6a219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182336#discussion_r927130740
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/psipred/default.nix b/pkgs/applications/science/biology/psipred/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    cd ./src
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/data
> +    cp psipred psipass2 chkparse seq2mtx ../BLAST+/runpsipredplus $out/bin
> +    cp -r ../data $out/
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    
    mkdir -p $out/bin $out/data
    cp psipred psipass2 chkparse seq2mtx ../BLAST+/runpsipredplus $out/bin
    cp -r ../data $out/
    
    runHook postInstall
  '';
```
Also, I suggest using `install -Dm755` instead of mkdir/cp here.
