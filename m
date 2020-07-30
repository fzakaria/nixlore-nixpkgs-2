From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-ident: switch to python3 interpreter
Date: Thu, 30 Jul 2020 11:01:28 +0000
Message-ID: <92912.rc462918654@nixpkgs.nixlore.dev>
In-Reply-To: <92912@nixpkgs.nixlore.dev>
References: <92912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92912#discussion_r462918654
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6926,7 +6926,7 @@ in
>  
>    ssdeep = callPackage ../tools/security/ssdeep { };
>  
> -  ssh-ident = callPackage ../tools/networking/ssh-ident { };
> +  ssh-ident = python3.pkgs.callPackage ../tools/networking/ssh-ident { };

Don't use `python3.pkgs.callPackage`. It is done elsewhere but should not be done because it does not compose.
