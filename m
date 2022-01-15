From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: 8.0.6 -> 8.1.0
Date: Sat, 15 Jan 2022 16:17:19 +0000
Message-ID: <154717.rc785329099@nixpkgs.nixlore.dev>
In-Reply-To: <154717.patch.1662d6cef03c@nixpkgs.nixlore.dev>
References: <154717@nixpkgs.nixlore.dev> <154717.patch.1662d6cef03c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154717#discussion_r785329099
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
> @@ -8,17 +8,17 @@
>  , xdg-utils
>  , nixosTests
>  
> -, withRoleTester ? true
> +, withRoleTester ? !stdenv.isDarwin

Since we skip tests on darwin we can save some build time as well. WDYT @justinas ?
