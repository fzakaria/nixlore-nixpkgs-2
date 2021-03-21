From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipmitool: fix security vulnerability
Date: Sun, 21 Mar 2021 17:44:09 +0000
Message-ID: <116250.rc598313419@nixpkgs.nixlore.dev>
In-Reply-To: <116250.patch.bf1beb93c53a@nixpkgs.nixlore.dev>
References: <116250@nixpkgs.nixlore.dev> <116250.patch.bf1beb93c53a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116250#discussion_r598313419
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/ipmitool/default.nix b/pkgs/tools/system/ipmitool/default.nix
> @@ -22,6 +22,11 @@ stdenv.mkDerivation {
>        url = "https://github.com/ipmitool/ipmitool/commit/5db314f694f75c575cd7c9ffe9ee57aaf3a88866.patch";
>        sha256 = "01niwrgajhrdhl441gzmw6v1r1yc3i8kn98db4b6smfn5fwdp1pa";
>      })
> +    # CVE-2020-5208 fix

If you instead set the `name = ` argument of  `fetchpatch` to something like `CVE-2020-5208.patch`, (some) automated tools are able to pick this up and mark this issue as fixed...
