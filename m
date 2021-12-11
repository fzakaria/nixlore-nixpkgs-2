From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/switch-to-configuration: Add small improvements
Date: Sat, 11 Dec 2021 13:54:34 +0000
Message-ID: <148751.rc767156715@nixpkgs.nixlore.dev>
In-Reply-To: <148751.patch.6f1e0dc34f72@nixpkgs.nixlore.dev>
References: <148751@nixpkgs.nixlore.dev> <148751.patch.6f1e0dc34f72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148751#discussion_r767156715
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -11,7 +11,6 @@
>  
>  my $out = "@out@";
>  
> -# FIXME: maybe we should use /proc/1/exe to get the current systemd.

> The first one doesn't make any sense because the directory where the
init binary resides does not contain other tools we need like
systemd-escape.

The idea would be to use something like `$(dirname $(readlink /proc/1/exe))/../../bin/` to get the corresponding binary path. So that FIXME does make sense but I'm not sure how relevant it actually is (I don't think that it should point to another Nix store path on a normal setup without any manual changes but I haven't looked at the details - usually `/run/current-system/sw/bin` should point to the systemd binaries that are currently in use).
