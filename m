From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: Fix "Save as Admin" #49643
Date: Fri, 12 Feb 2021 01:35:50 +0000
Message-ID: <102010.rc574942566@nixpkgs.nixlore.dev>
In-Reply-To: <102010.patch.220ef44720fb@nixpkgs.nixlore.dev>
References: <102010@nixpkgs.nixlore.dev> <102010.patch.220ef44720fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102010#discussion_r574942566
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

```suggestion
      lib.optionalString (system != "x86_64-darwin") ''
```
