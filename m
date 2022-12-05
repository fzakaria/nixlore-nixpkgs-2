From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hugegraph: init at 1.0.0
Date: Mon, 05 Dec 2022 08:54:18 +0000
Message-ID: <200756.rc1039314347@nixpkgs.nixlore.dev>
In-Reply-To: <200756.rc1038655067@nixpkgs.nixlore.dev>
References: <200756@nixpkgs.nixlore.dev> <200756.rc1038655067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200756#discussion_r1039314347
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/janusgraph/wrapper.nix b/pkgs/servers/nosql/janusgraph/wrapper.nix
> @@ -0,0 +1,53 @@
> [...]
> +, jdk11
> +, makeWrapper
> +}:
> +
> +stdenv.mkDerivation {
> +  inherit (janusgraph-unwrapped) pname version;
> +
> +  src = janusgraph-unwrapped;

I did not.

The unwrapped derivation exists to build source code in the same way as the binary release.

The wrapper takes the unwrapped derivation, which can be either a binary release or built from source, and prepares the jars, configs, and startup scripts as needed.
