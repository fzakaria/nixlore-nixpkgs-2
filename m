From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_p11: fix by pinning libp11 to openssl_1_1 as well
Date: Tue, 22 Nov 2022 13:21:28 +0000
Message-ID: <202345.rc1029319733@nixpkgs.nixlore.dev>
In-Reply-To: <202345.patch.6cb5f7bb7e34@nixpkgs.nixlore.dev>
References: <202345@nixpkgs.nixlore.dev> <202345.patch.6cb5f7bb7e34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202345#discussion_r1029319733
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25621,6 +25623,7 @@ with pkgs;
>    pam_mysql = callPackage ../os-specific/linux/pam_mysql { };
>  
>    pam_p11 = callPackage ../os-specific/linux/pam_p11 {
> +    # needs to match libp11

Not sure if it is worth it to put openssl into passthru of libp11 and use it from there.
