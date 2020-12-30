From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] credhub-cli: fix build under go1.15
Date: Wed, 30 Dec 2020 18:57:50 +0000
Message-ID: <107940.rc550295051@nixpkgs.nixlore.dev>
In-Reply-To: <107940.patch.36a44c4e8d07@nixpkgs.nixlore.dev>
References: <107940@nixpkgs.nixlore.dev> <107940.patch.36a44c4e8d07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107940#discussion_r550295051
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/credhub-cli/default.nix b/pkgs/tools/admin/credhub-cli/default.nix
> @@ -11,6 +11,10 @@ buildGoModule rec {
>      sha256 = "1j0i0b79ph2i52cj0qln8wvp6gwhl73akkn026h27vvmlw9sndc2";
>    };
>  
> +  patches = [
> +    ./test.diff

Please use fetchpatch with https://github.com/cloudfoundry-incubator/credhub-cli/commit/4bd1accd513dc5e163e155c4b428878ca0bcedbc.patch.
