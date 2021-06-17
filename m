From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modemmanager: 1.14.2 -> 1.16.6
Date: Thu, 17 Jun 2021 17:51:20 +0000
Message-ID: <127235.rc653807166@nixpkgs.nixlore.dev>
In-Reply-To: <127235.patch.8f4913e58c29@nixpkgs.nixlore.dev>
References: <127235@nixpkgs.nixlore.dev> <127235.patch.8f4913e58c29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127235#discussion_r653807166
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/modem-manager/default.nix b/pkgs/tools/networking/modem-manager/default.nix
> @@ -26,14 +44,20 @@ stdenv.mkDerivation rec {
>      "--with-systemd-journal"
>    ];
>  
> -  preCheck = ''
> +  # In Nixpkgs g-ir-scanner is patched to produce absolute paths, and

In NetworkManager and gjs, I solve this by creating a symlink to the build dir but I guess this is somewhat saner.
