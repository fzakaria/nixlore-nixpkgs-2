From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] udp2raw: init at 20200818.0
Date: Thu, 10 Nov 2022 02:32:19 +0000
Message-ID: <200430.rc1018594206@nixpkgs.nixlore.dev>
In-Reply-To: <200430.r1174996628@nixpkgs.nixlore.dev>
References: <200430@nixpkgs.nixlore.dev> <200430.r1174996628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200430#discussion_r1018594206
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/udp2raw/default.nix b/pkgs/tools/networking/udp2raw/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv

Your new package is not magically exported. So you must add this line into `pkgs/top-level/all-packages.nix`:
`udp2raw = callPackage ../tools/networking/udp2raw { };`
