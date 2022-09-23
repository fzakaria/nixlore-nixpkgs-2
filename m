From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `command-not-found` flake support
Date: Fri, 23 Sep 2022 15:37:37 +0000
Message-ID: <187894.rc978813010@nixpkgs.nixlore.dev>
In-Reply-To: <187894.rc959994532@nixpkgs.nixlore.dev>
References: <187894@nixpkgs.nixlore.dev> <187894.rc959994532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187894#discussion_r978813010
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/command-not-found.pl b/nixos/modules/programs/command-not-found/command-not-found.pl
> @@ -23,6 +23,16 @@
>  
>  my $len = !defined $res ? 0 : scalar @$res;
>  
> +sub nix_shell_run {
> +    my ($package, @ARGV) = @_;
> +    if ($ENV{"NIX_AUTO_RUN_FLAKE"} // "") {

That makes sense, but I can't seem to find a way to determine whether a system was built with a flake or not
