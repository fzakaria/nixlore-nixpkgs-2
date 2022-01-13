From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nscd: start in early boot
Date: Thu, 13 Jan 2022 20:38:44 +0000
Message-ID: <154928.rc784306854@nixpkgs.nixlore.dev>
In-Reply-To: <154928.patch.6ea1fff01def@nixpkgs.nixlore.dev>
References: <154928@nixpkgs.nixlore.dev> <154928.patch.6ea1fff01def@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154928#discussion_r784306854
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -474,6 +476,13 @@ sub filterUnits {
>  print STDERR "setting up tmpfiles\n";
>  system("@systemd@/bin/systemd-tmpfiles", "--create", "--remove", "--exclude-prefix=/dev") == 0 or $res = 3;
>  
> +# We need to start nscd before any other service, since they might need

Not a fan of yet another special case
