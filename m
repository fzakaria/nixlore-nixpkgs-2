From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/gitea: keep calling the file itself evaluatable
Date: Thu, 02 Mar 2023 18:27:22 +0000
Message-ID: <219203.rc1123547214@nixpkgs.nixlore.dev>
In-Reply-To: <219203.patch.3b02da3fddeb@nixpkgs.nixlore.dev>
References: <219203@nixpkgs.nixlore.dev> <219203.patch.3b02da3fddeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219203#discussion_r1123547214
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitea.nix b/nixos/tests/gitea.nix
> @@ -1,6 +1,6 @@
>  { system ? builtins.currentSystem,
>    config ? {},
> -  giteaPackage,
> +  giteaPackage ? "gitea",

I might be misunderstanding what you are trying to do here, but why not `pkgs.gitea`?
```suggestion
  giteaPackage ? pkgs.gitea,
```
Passing a string makes it much more difficult to pass an arbitrary (custom) package </3
