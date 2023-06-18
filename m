From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sysctl: raise default `vm.max_map_count` to 1048576
Date: Sun, 18 Jun 2023 19:40:47 +0000
Message-ID: <238459.rc1233367137@nixpkgs.nixlore.dev>
In-Reply-To: <238459.patch.e1a6c85c2ba5@nixpkgs.nixlore.dev>
References: <238459@nixpkgs.nixlore.dev> <238459.patch.e1a6c85c2ba5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238459#discussion_r1233367137
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxd.nix b/nixos/modules/virtualisation/lxd.nix
> @@ -177,7 +177,6 @@ in {
>        "fs.inotify.max_queued_events" = 1048576;
>        "fs.inotify.max_user_instances" = 1048576;
>        "fs.inotify.max_user_watches" = 1048576;
> -      "vm.max_map_count" = 262144;

turn this into an assert to test for ≥ 262144
