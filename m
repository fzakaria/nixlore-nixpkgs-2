From: "kazcw" <kazcw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lesspipe: fix cross-compile
Date: Tue, 12 Oct 2021 20:29:49 +0000
Message-ID: <141028.rc727480159@nixpkgs.nixlore.dev>
In-Reply-To: <141028.rc727390044@nixpkgs.nixlore.dev>
References: <141028@nixpkgs.nixlore.dev> <141028.rc727390044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141028#discussion_r727480159
X-GitHub-Login: kazcw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lesspipe/override-shell-detection.patch b/pkgs/tools/misc/lesspipe/override-shell-detection.patch
> @@ -0,0 +1,12 @@
> [...]
> ++++ b/configure
> +@@ -101,7 +101,8 @@
> + open OUT, ">lesspipe.sh.tmp";
> + my $in = 1;
> + my $anyin;
> +-my $shell = check_shell_vers();
> ++my $shell = $opt_shell;
> ++print OUT "#!$shell\n";

The script cannot be executed without the shebang
