From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iterm2: fix build
Date: Sun, 20 Feb 2022 15:03:37 +0000
Message-ID: <160417.rc810639216@nixpkgs.nixlore.dev>
In-Reply-To: <160417.patch.829ef15879a2@nixpkgs.nixlore.dev>
References: <160417@nixpkgs.nixlore.dev> <160417.patch.829ef15879a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160417#discussion_r810639216
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/iterm2/default.nix b/pkgs/applications/terminal-emulators/iterm2/default.nix
> @@ -1,48 +1,35 @@
> [...]
>  
> -  preConfigure = "LD=$CC";
> -  makeFlagsArray = ["Nix"];
> -  installPhase = ''
> -    mkdir -p $out/Applications
> -    mv Build/Products/Deployment/iTerm2.app $out/Applications/iTerm.app
> -  '';
> +  dontBuild = true;

```suggestion
  dontPatch = true;
  dontConfigure = true;
  dontBuild = true;
```
