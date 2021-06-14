From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon-archive: init at 1.3.1
Date: Mon, 14 Jun 2021 01:39:31 +0000
Message-ID: <116181.rc650608760@nixpkgs.nixlore.dev>
In-Reply-To: <116181.patch.0af0d5c5c329@nixpkgs.nixlore.dev>
References: <116181@nixpkgs.nixlore.dev> <116181.patch.0af0d5c5c329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116181#discussion_r650608760
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24489,6 +24489,8 @@ in
>  
>    magnetico = callPackage ../applications/networking/p2p/magnetico { };
>  
> +  mastodon-archive = python3Packages.callPackage ../applications/backup/mastodon-archive { };

According to the readme, this is meant to also be used as an application. Do you mind adding the following to `pkgs/top-level/all-packages.nix`:
```
  <pkg-name> = with python3Packages; toPythonApplication <python-module>;
```
More information on this can be found [here](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#topythonapplication-function)
