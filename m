From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idris2: init at version 0.2.0-840e020
Date: Sat, 23 May 2020 07:15:02 +0000
Message-ID: <88645.rc429522121@nixpkgs.nixlore.dev>
In-Reply-To: <88645.patch.074c9cbe1cd4@nixpkgs.nixlore.dev>
References: <88645@nixpkgs.nixlore.dev> <88645.patch.074c9cbe1cd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88645#discussion_r429522121
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  prePatch = ''
> +    patchShebangs --build tests
> +  '';
> +
> +  makeFlags = "PREFIX=$(out)";
> +
> +  # The name of the main executable of pkgs.chez is `scheme`
> +  buildFlags = "bootstrap SCHEME=scheme";

```suggestion
  buildFlags = ["bootstrap" "SCHEME=scheme"];
```
