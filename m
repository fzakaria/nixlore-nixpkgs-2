From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Tue, 11 Oct 2022 18:40:45 +0000
Message-ID: <194310.rc992665928@nixpkgs.nixlore.dev>
In-Reply-To: <194310.rc990771548@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev> <194310.rc990771548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#discussion_r992665928
X-GitHub-Login: SuperSandro2000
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

Yes, symlinkJoin does not use pname https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/trivial-builders.nix#L440-L461 and this creates it as an env variable in the builder.
