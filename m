From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Implement overrideAttrs that composes with buildEnv/withExtensions
Date: Mon, 08 Nov 2021 19:33:20 +0000
Message-ID: <144564.rc745032531@nixpkgs.nixlore.dev>
In-Reply-To: <144564.rc745031171@nixpkgs.nixlore.dev>
References: <144564@nixpkgs.nixlore.dev> <144564.rc745031171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144564#discussion_r745032531
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
> @@ -37,6 +37,8 @@ with pkgs;
>  
>    cross = callPackage ./cross {};
>  
> +  php = recurseIntoAttrs (callPackages ./php {});

Less expensive tests. There's IMHO no need for a QEMU VM for such a "small" testcase.
