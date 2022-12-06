From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hugegraph: init at 1.0.0
Date: Tue, 06 Dec 2022 07:46:00 +0000
Message-ID: <200756.rc1040605087@nixpkgs.nixlore.dev>
In-Reply-To: <200756.rc1038655067@nixpkgs.nixlore.dev>
References: <200756@nixpkgs.nixlore.dev> <200756.rc1038655067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200756#discussion_r1040605087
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

You're right, it is now possible to replace the binary zip download with a GitHub source fetch at the version tag. But I figured, since an official binary release exists, we might as well use it; if the source build ever breaks, the binary release will keep working.

The rationale for exposing both unwrapped and wrapped versions is for debugging purposes. Building the unwrapped package should be the equivalent of downloading a binary release. The unwrapped package is the `default.nix` that I wish was present upstream. It is also a fallback in case the wrapper fails, or is not desired, e.g. on platforms other than NixOS.
