From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Implement a packages option for tmpfiles
Date: Tue, 14 Jul 2020 12:26:51 +0000
Message-ID: <93073.rc454318234@nixpkgs.nixlore.dev>
In-Reply-To: <93073.rc454312460@nixpkgs.nixlore.dev>
References: <93073@nixpkgs.nixlore.dev> <93073.rc454312460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93073#discussion_r454318234
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -992,24 +1008,18 @@ in
> [...]
> +      "tmpfiles.d".source = (pkgs.symlinkJoin {
> +        name = "tmpfiles.d";
> +        paths = cfg.tmpfiles.packages;
> +        postBuild = ''
> +          for i in $(cat $pathsPath); do
> +            test -d $i/lib/tmpfiles.d || (
> +              echo "ERROR: The path $i was passed to systemd.tmpfiles.packages but does not contain the folder lib/tmpfiles.d"
> +              exit 1

I'm >90% sure this works and tested it with `systemd.tmpfiles.packages = [ pkgs.hello ];`.
Actually… yeah, this probably only exits the subshell, *but* all phases run with `set -e`, so this does fail the whole build.
