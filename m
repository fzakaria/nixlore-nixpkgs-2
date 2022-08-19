From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pocketbase: init at 0.4.2
Date: Fri, 19 Aug 2022 13:43:30 +0000
Message-ID: <187024.rc950205120@nixpkgs.nixlore.dev>
In-Reply-To: <187024.rc950190238@nixpkgs.nixlore.dev>
References: <187024@nixpkgs.nixlore.dev> <187024.rc950190238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187024#discussion_r950205120
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/pocketbase/default.nix b/pkgs/development/web/pocketbase/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  # This is the released subpackage from upstream repo
> +  subPackages = [ "examples/base" ];
> +
> +  CGO_ENABLED = 0;
> +
> +  ldflags = [
> +    "-s"

Seems like all these flags are pretty common around Go packages in nixpkgs? Also, they come from the upstream build instructions anyway. 

I can write the explanations if you still think that is necessary. 

Edit: the `-X` flag sets a key value pair, which is used internally for the key.
`-s` and `-w` are mostly for debugging, and are usually omitted from releases. I must say I am not a Go developer, so my knowledge is limited.
