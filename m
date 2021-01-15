From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: Fix "Save as Admin" #49643
Date: Fri, 15 Jan 2021 08:47:28 +0000
Message-ID: <102010.rc558058280@nixpkgs.nixlore.dev>
In-Reply-To: <102010.rc514120289@nixpkgs.nixlore.dev>
References: <102010@nixpkgs.nixlore.dev> <102010.rc514120289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102010#discussion_r558058280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -69,6 +69,16 @@ in
>      dontBuild = true;
>      dontConfigure = true;
>  
> +    patchPhase =
> +      if system != "x86_64-darwin" then ''

I would prefer if we apply this unconditionally to prevent bit rot as long as it does not break something not already broken on darwin.
