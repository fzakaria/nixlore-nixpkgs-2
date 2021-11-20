From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd-tod: fix the build
Date: Sat, 20 Nov 2021 10:57:58 +0000
Message-ID: <146737.rc753662962@nixpkgs.nixlore.dev>
In-Reply-To: <146737.patch.5efc4fbb0c3c@nixpkgs.nixlore.dev>
References: <146737@nixpkgs.nixlore.dev> <146737.patch.5efc4fbb0c3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146737#discussion_r753662962
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fprintd/tod.nix b/pkgs/tools/security/fprintd/tod.nix
> @@ -0,0 +1,23 @@
> +{ fetchFromGitLab
> +, fprintd
> +, libfprint-tod
> +}:
> +
> +fprintd.overrideAttrs (oldAttrs:

```suggestion
(fprintd.override { libfprint = libfprintd-tod; }).overrideAttrs (oldAttrs:
```
