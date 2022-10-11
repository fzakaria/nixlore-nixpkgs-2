From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Tue, 11 Oct 2022 18:43:52 +0000
Message-ID: <194310.rc992668667@nixpkgs.nixlore.dev>
In-Reply-To: <194310.rc990771548@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev> <194310.rc990771548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#discussion_r992668667
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl-impersonate/default.nix b/pkgs/tools/networking/curl-impersonate/default.nix
> @@ -1,27 +1,188 @@
> [...]
>    };
> +in
> +
> +symlinkJoin rec {
> +  pname = "curl-impersonate";
> +  inherit (passthru.curl-impersonate-ff) version meta;
> +
> +  name = "${pname}-${version}";

I added that in case any downstream code expects `pname` or `version` attrs (and still had to add the `name` attr because `symlinkJoin` requires it)

I'll move them to passthru unless you would rather something else
