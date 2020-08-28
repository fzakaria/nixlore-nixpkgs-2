From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnvim: add librsvg
Date: Fri, 28 Aug 2020 20:48:06 +0000
Message-ID: <96552.rc479527470@nixpkgs.nixlore.dev>
In-Reply-To: <96552.patch.963d12f3aeca@nixpkgs.nixlore.dev>
References: <96552@nixpkgs.nixlore.dev> <96552.patch.963d12f3aeca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96552#discussion_r479527470
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/gnvim/wrapper.nix b/pkgs/applications/editors/neovim/gnvim/wrapper.nix
> @@ -30,8 +37,15 @@ stdenv.mkDerivation {
>  
>    preferLocalBuild = true;
>  
> +  dontWrapGApps = true;
> +  strictDeps = false;

```suggestion
  # With strictDeps, wrapGAppsHook & co. do not pick up the dependencies correctly.
  strictDeps = false;
```
