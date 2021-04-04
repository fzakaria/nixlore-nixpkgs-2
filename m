From: "aaschmid" <aaschmid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmlint: darwin.support
Date: Sun, 04 Apr 2021 18:50:30 +0000
Message-ID: <118461.rc606839844@nixpkgs.nixlore.dev>
In-Reply-To: <118461.rc606835626@nixpkgs.nixlore.dev>
References: <118461@nixpkgs.nixlore.dev> <118461.rc606835626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118461#discussion_r606839844
X-GitHub-Login: aaschmid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rmlint/default.nix b/pkgs/tools/misc/rmlint/default.nix
> @@ -59,7 +61,9 @@ stdenv.mkDerivation rec {
>  
>    # this doesn't seem to support configureFlags, and appends $out afterwards,
>    # so add the --without-gui in front of it
> -  prefixKey = lib.optionalString (!withGui) " --without-gui " + "--prefix=";
> +  prefixKey = lib.optionalString (!withGui) " --without-gui "
> +    + lib.optionalString (stdenv.isDarwin) " --without-gettext "

Note: the parentheses around `!withGui` are required due to the `!`
