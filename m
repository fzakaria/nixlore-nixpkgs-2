From: "ribose-jeffreylau" <ribose-jeffreylau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rnp: init at 0.14.0-gffcfb63
Date: Thu, 25 Feb 2021 08:20:49 +0000
Message-ID: <114238.rc582628473@nixpkgs.nixlore.dev>
In-Reply-To: <114238.rc582619238@nixpkgs.nixlore.dev>
References: <114238@nixpkgs.nixlore.dev> <114238.rc582619238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114238#discussion_r582628473
X-GitHub-Login: ribose-jeffreylau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rnp/default.nix b/pkgs/tools/security/rnp/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  rev = "ffcfb6319ffd5dfe0146bc119a3c8eb994c132a2";
> +in
> +stdenv.mkDerivation rec {
> +  pname = "rnp";
> +  version = "v0.14.0-1-g${builtins.substring 0 7 rev}+${toString SOURCE_DATE_EPOCH}";
> +
> +  # For generating the correct timestamp in cmake
> +  SOURCE_DATE_EPOCH = 1613923200;

Thanks for the feedback.

I'd like to know if there's a way to have two kinds of "version" attributes, one for Nix (to keep to nixpkgs's standards) and one for the build process to use (to make it not fail).  If not, then I'll have to come up with something else.

The reason I ask is that since this package is built from a Git commit, according to Nix's packaging guidelines the version should contain `unstable` and the date in `yyyy-mm-dd` format.  However, setting this would break the build process --- it parses its full name and tries to match it with a specific regex pattern, which is unfulfilled by e.g. `unstable-2021-02-21`, but is fulfilled by the string in the above snippet.

Your help is appreciated.
