From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixpkgs/NixOS manuals: devmode feature
Date: Wed, 12 Jul 2023 19:17:00 +0000
Message-ID: <243062.rc1261628999@nixpkgs.nixlore.dev>
In-Reply-To: <243062.patch.a064709342b6@nixpkgs.nixlore.dev>
References: <243062@nixpkgs.nixlore.dev> <243062.patch.a064709342b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243062#discussion_r1261628999
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/web-devmode.nix b/pkgs/tools/nix/web-devmode.nix
> @@ -0,0 +1,62 @@
> [...]
> +    export out=$(mktemp -d)
> +    # build result expected here
> +    export out_link=$out/result
> +    # where the HTTP server serves from
> +    export serve=$out/serve
> +
> +    # An initial build and copy. Subsequent ones will be reactions to file changes.
> +    ${build_and_copy + /bin/build_and_copy}

if this fails the entire script still continues, with no manual to serve. ctrl-c while this command runs also does not abort the entire script and starts the server instead, which is not what we would want to happen.
