From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nscd: start in early boot
Date: Sat, 15 Jan 2022 06:10:57 +0000
Message-ID: <154928.rc785276470@nixpkgs.nixlore.dev>
In-Reply-To: <154928.rc784306854@nixpkgs.nixlore.dev>
References: <154928@nixpkgs.nixlore.dev> <154928.rc784306854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154928#discussion_r785276470
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -474,6 +476,13 @@ sub filterUnits {
>  print STDERR "setting up tmpfiles\n";
>  system("@systemd@/bin/systemd-tmpfiles", "--create", "--remove", "--exclude-prefix=/dev") == 0 or $res = 3;
>  
> +# We need to start nscd before any other service, since they might need

I don't see a way around it without that does not involve getting rid of nscd.
