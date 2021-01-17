From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils: 2019-05-03 -> 0.0.2
Date: Sun, 17 Jan 2021 23:52:16 +0000
Message-ID: <109025.rc559258644@nixpkgs.nixlore.dev>
In-Reply-To: <109025.rc555364353@nixpkgs.nixlore.dev>
References: <109025@nixpkgs.nixlore.dev> <109025.rc555364353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109025#discussion_r559258644
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/uutils-coreutils/default.nix b/pkgs/tools/misc/uutils-coreutils/default.nix
> @@ -2,19 +2,24 @@
> [...]
>      owner = "uutils";
>      repo = "coreutils";
> -    rev = "036dd812958ace22d973acf7b370f58072049dac";
> -    sha256 = "0d9w3iiphhsk7l5l34682wayp90rgq5a3d94l3qdvhcqkfmpg727";
> +    rev = version;
> +    sha256 = "0rlvwmyk8c597x1krvlyyqhk1m7g2pz2rkwsam8yj3ksb670g53j";
>    };
> +in

> Is there a reason for that other than your personal preference?

There is no good reason to use a let in here. rec is shorter, cleaner, easier to understand even for non functional programmers and more commonly used which makes it easier to do treewide changes against it. Please change it.
