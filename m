From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bacula: fix for #89057 - systemd and bacula fight
Date: Sat, 12 Dec 2020 02:49:11 +0000
Message-ID: <106689.rc541483082@nixpkgs.nixlore.dev>
In-Reply-To: <106689.patch.f7cd2c0ee3fd@nixpkgs.nixlore.dev>
References: <106689@nixpkgs.nixlore.dev> <106689.patch.f7cd2c0ee3fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106689#discussion_r541483082
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bacula.nix b/nixos/modules/services/backup/bacula.nix
> @@ -6,15 +6,14 @@
>  with lib;
>  
>  let
> -  libDir = "/var/lib/bacula";

This was the original directory that systemd insists on taking ownership of and setting as root.  This isn't going to work because the applications works as the user "bacula" so can't read and write to it.
