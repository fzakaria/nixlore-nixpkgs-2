From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `command-not-found` flake support
Date: Wed, 31 Aug 2022 20:34:20 +0000
Message-ID: <187894.rc960002358@nixpkgs.nixlore.dev>
In-Reply-To: <187894.rc959994532@nixpkgs.nixlore.dev>
References: <187894@nixpkgs.nixlore.dev> <187894.rc959994532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187894#discussion_r960002358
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

Are there nixos options for `NIX_AUTO_RUN` and `NIX_AUTO_RUN_INTERACTIVE`? I'm just setting environment variables atm: https://github.com/RyanGibb/nixos/blob/8fba04b5b45a4589f90094ae7843fd716ed11842/modules/common/default.nix#L71-L74
