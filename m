From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.Libsystem: fix existing file error during build
Date: Mon, 12 Jun 2023 13:31:56 +0000
Message-ID: <237348.rc1226673630@nixpkgs.nixlore.dev>
In-Reply-To: <237348.rc1226656861@nixpkgs.nixlore.dev>
References: <237348@nixpkgs.nixlore.dev> <237348.rc1226656861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237348#discussion_r1226673630
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libc/default.nix b/pkgs/os-specific/darwin/apple-source-releases/Libc/default.nix
> @@ -1,4 +1,4 @@
> -{ appleDerivation', stdenvNoCC, ed, unifdef, Libc_old, Libc_10-9 }:
> +{ appleDerivation', fetchFromGitHub, stdenvNoCC, ed, unifdef, Libc_10-9, xnu }:

I’ll drop and repush. I think those are left over from an earlier approach I took that copied the files into Libc, which wouldn’t actually resolve the issue of conflicts when building Libsystem.
