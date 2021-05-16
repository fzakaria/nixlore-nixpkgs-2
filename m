From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hetzner-kube: fix darwin build
Date: Sun, 16 May 2021 23:32:25 +0000
Message-ID: <123212.rc633154737@nixpkgs.nixlore.dev>
In-Reply-To: <123212.rc633141709@nixpkgs.nixlore.dev>
References: <123212@nixpkgs.nixlore.dev> <123212.rc633141709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123212#discussion_r633154737
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/hetzner-kube/default.nix b/pkgs/applications/networking/cluster/hetzner-kube/default.nix
> @@ -11,6 +11,13 @@ buildGoModule rec {
>      sha256 = "1iqgpmljqx6rhmvsir2675waj78amcfiw08knwvlmavjgpxx2ysw";
>    };
>  
> +  patches = [
> +    # Use $HOME instead of the OS user database.
> +    # Upstream PR: https://github.com/xetys/hetzner-kube/pull/346
> +    # Unfortunately, the PR patch does not apply against release.
> +    ./fix-home.patch

If not please upstream it.
