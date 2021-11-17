From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kuma: init at 1.4.0 (missing components)
Date: Wed, 17 Nov 2021 21:20:01 +0000
Message-ID: <145166.rc751644679@nixpkgs.nixlore.dev>
In-Reply-To: <145166.patch.c60adb947e36@nixpkgs.nixlore.dev>
References: <145166@nixpkgs.nixlore.dev> <145166.patch.c60adb947e36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145166#discussion_r751644679
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kuma/default.nix b/pkgs/applications/networking/cluster/kuma/default.nix
> @@ -1,19 +1,39 @@
> [...]
> +, fetchFromGitHub
> +, buildGoModule
> +, coredns
> +, isFull ? true
> +, enableGateway ? false
> +, pname ? "kuma"
> +, version ? "1.3.1"
> +, components ? ["kumactl"]

Such a construct is error prone and sometimes does weird and unexpected things. It would be easier to know what exactly is happening if you move it into a let in or inline.
