From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bcachefs-tools: add symlink for mount.bcachefs and fix runtime deps
Date: Fri, 30 Dec 2022 09:02:41 +0000
Message-ID: <208257.rc1059300351@nixpkgs.nixlore.dev>
In-Reply-To: <208257.patch.655e07253340@nixpkgs.nixlore.dev>
References: <208257@nixpkgs.nixlore.dev> <208257.patch.655e07253340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208257#discussion_r1059300351
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
> @@ -42,7 +42,10 @@ in
>  {
>    config = mkIf (elem "bcachefs" config.boot.supportedFilesystems) (mkMerge [
>      {
> -      system.fsPackages = [ pkgs.bcachefs-tools ];
> +      # we don't want bachefs in fsPackages for systemd-initrd because we will
> +      # to provide the unwrapped version of mount.bcachefs via extraBin into scope.

I think this comment needs rewording. (I failed to parse it.)
