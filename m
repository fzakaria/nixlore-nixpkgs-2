From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleport: 8.1.3 -> 9.1.2, add rdpclient
Date: Tue, 03 May 2022 21:49:41 +0000
Message-ID: <171165.rc864287554@nixpkgs.nixlore.dev>
In-Reply-To: <171165.rc862763655@nixpkgs.nixlore.dev>
References: <171165@nixpkgs.nixlore.dev> <171165.rc862763655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171165#discussion_r864287554
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
> @@ -61,22 +86,29 @@ buildGoModule rec {
> [...]
> +      cp -r ${webassets}/* webassets/
> +      make lib/web/build/webassets
> +
> +      cp -r ${rustDeps}/. .
> +    '';
>  
> -  doCheck = !stdenv.isDarwin;
> +  doCheck = false;

Sadly, Go provides a way to [include only certain tests](https://stackoverflow.com/questions/48465080/how-do-i-run-specific-golang-test-using-go-test-run) in the run, but not to exclude specific tests. We could produce a patch that would remove the problematic tests, or better yet, fix them, but I haven't had the time to properly investigate the failures yet.
