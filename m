From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtree: 3.1.0 -> 3.1.1
Date: Fri, 07 Jul 2023 08:58:42 +0000
Message-ID: <241100.rc1255498155@nixpkgs.nixlore.dev>
In-Reply-To: <241100.rc1254566755@nixpkgs.nixlore.dev>
References: <241100@nixpkgs.nixlore.dev> <241100.rc1254566755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241100#discussion_r1255498155
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/libtree/default.nix b/pkgs/development/tools/misc/libtree/default.nix
> @@ -1,36 +1,42 @@
> [...]
> +      version = finalAttrs.version;
> +    };
> +    checkCoreUtils = self: runCommand "${finalAttrs.pname}-ls-test" {
> +      nativeBuildInputs = [ self coreutils dieHook ];
> +    } ''
> +      ${self}/bin/libtree ${coreutils}/bin/ls > $out || die "libtree failed to show dependencies."
> +      [ -s $out ]
> +    '';

Hmm I don't remember the context for the test thing, but jtojnar is right AFAIK.
