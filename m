From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add musl patches
Date: Sun, 17 Oct 2021 15:41:52 +0000
Message-ID: <141980.rc730435023@nixpkgs.nixlore.dev>
In-Reply-To: <141980.rc730434562@nixpkgs.nixlore.dev>
References: <141980@nixpkgs.nixlore.dev> <141980.rc730434562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141980#discussion_r730435023
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -75,24 +76,24 @@
> [...]
>  , withHostnamed ? true
>  , withHwdb ? true
> -, withImportd ? true
> +, withImportd ? !stdenv.hostPlatform.isMusl
>  , withLibBPF ? false # currently fails while generating BPF objects
>  , withLocaled ? true
> -, withLogind ? true
> +, withLogind ? !stdenv.hostPlatform.isMusl

Sounds like something that can be fixed as followup, if somebody wants to.
