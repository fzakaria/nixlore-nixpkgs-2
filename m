From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: Fix systemd-cryptenroll TPM2 + fix systemd-tmpfiles-setup-dev.service
Date: Thu, 05 May 2022 22:00:26 +0000
Message-ID: <171242.rc866346193@nixpkgs.nixlore.dev>
In-Reply-To: <171242.rc862863972@nixpkgs.nixlore.dev>
References: <171242@nixpkgs.nixlore.dev> <171242.rc862863972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171242#discussion_r866346193
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -641,12 +643,6 @@ stdenv.mkDerivation {
>    '';
>  
>    postInstall = ''
> -    # sysinit.target: Don't depend on
> -    # systemd-tmpfiles-setup.service. This interferes with NixOps's
> -    # send-keys feature (since sshd.service depends indirectly on
> -    # sysinit.target).
> -    mv $out/lib/systemd/system/sysinit.target.wants/systemd-tmpfiles-setup-dev.service $out/lib/systemd/system/multi-user.target.wants/

Done: https://github.com/NixOS/nixpkgs/pull/171723
