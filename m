From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalp: init at unstable-2022-03-15
Date: Thu, 07 Jul 2022 21:18:22 +0000
Message-ID: <180507.rc916288709@nixpkgs.nixlore.dev>
In-Reply-To: <180507.patch.356ac6d6ae8a@nixpkgs.nixlore.dev>
References: <180507@nixpkgs.nixlore.dev> <180507.patch.356ac6d6ae8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180507#discussion_r916288709
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/scalp/default.nix b/pkgs/applications/science/math/scalp/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  ];
> +
> +  doInstallCheck = true;
> +
> +  installCheckPhase = ''
> +    ctest
> +  '';
> +

Why not `checkPhase`? If you have an issue with the libraries not being found, you have to set `-DCMAKE_SKIP_BUILD_RPATH=OFF` (it's being worked on #108496)

And you have to add the pre and post hooks:

```
checkPhase = ''
  runHook preCheck
  ctest
  runHook postCheck
'';
```
