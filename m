From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hetzner-kube: fix darwin build
Date: Mon, 17 May 2021 05:44:31 +0000
Message-ID: <123212.rc633235462@nixpkgs.nixlore.dev>
In-Reply-To: <123212.rc633141709@nixpkgs.nixlore.dev>
References: <123212@nixpkgs.nixlore.dev> <123212.rc633141709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123212#discussion_r633235462
X-GitHub-Login: stephank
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

I did upstream it (that's the PR link). It's just that the PR against upstream `master` does not apply to the release we're using because of minor conflicts.

Does the comment need improvement?
