From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: Split `mkdir` mode into `chmod` command for clarity
Date: Thu, 31 Oct 2024 19:09:20 +0000
Message-ID: <236740.rc1825046675@nixpkgs.nixlore.dev>
In-Reply-To: <236740.rc1824403821@nixpkgs.nixlore.dev>
References: <236740@nixpkgs.nixlore.dev> <236740.rc1824403821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236740#discussion_r1825046675
X-GitHub-Login: l0b0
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

Yes, the idea was to do a refactor, not to change the functionality to the one potentially intended by the original author. Future commits could change the semantics of this code, if deemed necessary.
