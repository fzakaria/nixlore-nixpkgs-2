From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbqa: init at 1.7.0
Date: Wed, 09 Aug 2023 13:37:50 +0000
Message-ID: <245670.rc1288498456@nixpkgs.nixlore.dev>
In-Reply-To: <245670.rc1287848004@nixpkgs.nixlore.dev>
References: <245670@nixpkgs.nixlore.dev> <245670.rc1287848004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245670#discussion_r1288498456
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nbqa/default.nix b/pkgs/tools/misc/nbqa/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  '';
> +
> +  preCheck = ''
> +    # Allow the tests to run `nbqa` itself from the path
> +    export PATH="$out/bin":"$PATH"
> +  '';
> +
> +  nativeCheckInputs = [

nixpkgs has many maintainers, and a large number of PRs are submitted every day.
In order to maintain and review them continuously, it would be easier for both sides to follow a certain convention.
As long as it is not a bad practice, the opinion of the package maintainer can be respected, but there needs to be a good reason for doing something out of the convention.

Of course, undocumented practices are not good, and we need to try to resolve them.
