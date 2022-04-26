From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: 0.13.30 -> 0.14.6
Date: Tue, 26 Apr 2022 23:19:24 +0000
Message-ID: <170442.rc859218871@nixpkgs.nixlore.dev>
In-Reply-To: <170442.patch.1d4f4d343719@nixpkgs.nixlore.dev>
References: <170442@nixpkgs.nixlore.dev> <170442.patch.1d4f4d343719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170442#discussion_r859218871
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obsidian/default.nix b/pkgs/applications/misc/obsidian/default.nix
> @@ -12,20 +12,20 @@
> [...]
> +    maintainers = with maintainers; [ atila conradmearns zaninime opeik ];
>    };
>  
>    filename = if stdenv.isDarwin then "Obsidian-${version}-universal.dmg" else "obsidian-${version}.tar.gz";
>    src = fetchurl {
>      url = "https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/${filename}";
> -    sha256 = if stdenv.isDarwin then "128kgqkf54ljkglwqa6i0qnfqhhmsv7hwbaqnml95n5dzyxrbm4s" else "00gip6pvkbywywlx71j87sxyh8yhkd36i1ydncbpnhsplr6smsq3";
> +    sha256 = if stdenv.isDarwin then "128kgqkf54ljkglwqa6i0qnfqhhmsv7hwbaqnml95n5dzyxrbm4s" else "sha256-KieAE13SIYHDoXTqzk1QY+TPjwF9LRzlfm1yFg9hsTc=";

You forgot to update darwin's sha256
```
$ nix-prefetch-url "https://github.com/obsidianmd/obsidian-releases/releases/download/v0.14.6/Obsidian-0.14.6-universal.dmg"
1zzccwlim3gi6f5czzyddqjzy1xsk6ayx1hljhw6bmnid72km3q2
```
```suggestion
    sha256 = if stdenv.isDarwin then "1zzccwlim3gi6f5czzyddqjzy1xsk6ayx1hljhw6bmnid72km3q2" else "sha256-KieAE13SIYHDoXTqzk1QY+TPjwF9LRzlfm1yFg9hsTc=";
```
