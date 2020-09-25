From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix shebang for binaries in JRuby
Date: Fri, 25 Sep 2020 00:57:59 +0000
Message-ID: <98693.rc494689238@nixpkgs.nixlore.dev>
In-Reply-To: <98693.patch.8da7bd63ca2b@nixpkgs.nixlore.dev>
References: <98693@nixpkgs.nixlore.dev> <98693.patch.8da7bd63ca2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98693#discussion_r494689238
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/jruby/default.nix b/pkgs/development/interpreters/jruby/default.nix
> @@ -40,6 +40,10 @@ jruby = stdenv.mkDerivation rec {
>       EOF
>    '';
>  
> +  postFixup = ''
> +    PATH=$out/bin:$PATH patchShebangs $out/bin
> +  '';

@Infinisil ty
