From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: Split `mkdir` mode into `chmod` command for clarity
Date: Fri, 01 Nov 2024 02:46:06 +0000
Message-ID: <236740.rc1825369762@nixpkgs.nixlore.dev>
In-Reply-To: <236740.rc1824403821@nixpkgs.nixlore.dev>
References: <236740@nixpkgs.nixlore.dev> <236740.rc1824403821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236740#discussion_r1825369762
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-modules.chapter.md b/nixos/doc/manual/development/writing-modules.chapter.md
> @@ -141,7 +141,8 @@ in {
>          path  = [ pkgs.su ];
>          script =
>            ''
> -            mkdir -m 0755 -p $(dirname ${toString cfg.output})
> +            mkdir -p $(dirname ${toString cfg.output})
> +            chmod 0755 $(dirname ${toString cfg.output})

So this is only to suppress warning here?
