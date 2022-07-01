From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] colima: 0.4.2 -> 0.4.4
Date: Fri, 01 Jul 2022 13:34:03 +0000
Message-ID: <179522.rc911968533@nixpkgs.nixlore.dev>
In-Reply-To: <179522.rc911921687@nixpkgs.nixlore.dev>
References: <179522@nixpkgs.nixlore.dev> <179522.rc911921687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179522#discussion_r911968533
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
> @@ -1,54 +1,66 @@
> [...]
>  , fetchFromGitHub
>  , installShellFiles
>  , lima
>  , makeWrapper
> +, qemu
> +, testers
> +, colima
> +, runCommand

@06kellyjac
runCommand slipped through, thanks for catching that.

- qemu is used by the wrapper
- testers and colima (the package itself) are used in passthru for testing. Adopted from here https://nixos.org/manual/nixpkgs/stable/#chap-testers
