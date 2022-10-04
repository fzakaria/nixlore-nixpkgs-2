From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Tue, 04 Oct 2022 14:15:36 +0000
Message-ID: <172736.rc986925660@nixpkgs.nixlore.dev>
In-Reply-To: <172736.patch.c36f929dee42@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev> <172736.patch.c36f929dee42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#discussion_r986925660
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/examples.nix b/pkgs/build-support/docker/examples.nix
> @@ -715,4 +715,118 @@ rec {
>      config = {
>      };
>    };
> +
> +  nix-shell-basic = buildNixShellImage {

```suggestion
  nix-shell-basic = streamNixShellImage {
```

(here and all instances below)

This avoids putting redundant docker image data in the NixOS binary cache.
