From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaka-packager: init at 2.6.1
Date: Sat, 19 Aug 2023 08:05:54 +0000
Message-ID: <231366.rc1299152846@nixpkgs.nixlore.dev>
In-Reply-To: <231366.patch.6aaaf8a00ce1@nixpkgs.nixlore.dev>
References: <231366@nixpkgs.nixlore.dev> <231366.patch.6aaaf8a00ce1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231366#discussion_r1299152846
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/shaka-packager/default.nix b/pkgs/applications/video/shaka-packager/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  passthru.tests = {
> +    simple = runCommand "${pname}-test" { } ''
> +      ${shaka-packager}/bin/packager -version | grep ${version} > $out
> +      touch $out
> +    '';
> +  };
> +
> +  meta = {

While you're at it, could you sort the `meta` attributes alphabetically?
