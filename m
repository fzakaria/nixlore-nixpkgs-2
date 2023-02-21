From: "software-artificer" <software-artificer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Systemd optional deps
Date: Tue, 21 Feb 2023 08:15:30 +0000
Message-ID: <217249.rc1112701246@nixpkgs.nixlore.dev>
In-Reply-To: <217249.patch.68cd5bdc83d0@nixpkgs.nixlore.dev>
References: <217249@nixpkgs.nixlore.dev> <217249.patch.68cd5bdc83d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217249#discussion_r1112701246
X-GitHub-Login: software-artificer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26702,14 +26704,17 @@ with pkgs;
>      withHomed = false;
>      withHwdb = false;
>      withImportd = false;
> +    withKmod = false;

As far as I understand we only care about the `libudev` provided by the `systemdMinimal`, so I have disabled the `kmod` integration here, because AFAIK it is only used by the `systemd-modules-load`, but not in the Udev implementation ([this](https://github.com/systemd/systemd/blob/main/src/udev/udev-builtin-kmod.c) is used instead).
