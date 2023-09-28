From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _9base: init at unstable-2019-09-11
Date: Thu, 28 Sep 2023 12:09:46 +0000
Message-ID: <214932.rc1340032100@nixpkgs.nixlore.dev>
In-Reply-To: <214932.rc1191506110@nixpkgs.nixlore.dev>
References: <214932@nixpkgs.nixlore.dev> <214932.rc1191506110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214932#discussion_r1340032100
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/9base/config-substitutions.patch b/pkgs/tools/system/9base/config-substitutions.patch
> @@ -0,0 +1,48 @@
> [...]
> + # paths
> +-PREFIX      = /usr/local/plan9
> ++PREFIX      = @PREFIX@
> + MANPREFIX   = ${PREFIX}/share/man
> + 
> + VERSION     = 7
> +-OBJTYPE     = 386
> ++OBJTYPE     = @PROCESSOR@

That's because of `./getcallerpc-use-macro-or-stub.patch` making it unused. I've modified the patch to just strip that
