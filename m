From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst123: init at 0.4.1
Date: Sat, 12 Aug 2023 23:51:09 +0000
Message-ID: <248105.rc1292554225@nixpkgs.nixlore.dev>
In-Reply-To: <248105.rc1290594353@nixpkgs.nixlore.dev>
References: <248105@nixpkgs.nixlore.dev> <248105.rc1290594353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248105#discussion_r1292554225
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gst123/default.nix b/pkgs/applications/audio/gst123/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "gst123";
> +  version = "0.4.0";
> +  src = fetchurl {
> +    url = "https://github.com/swesterfeld/gst123/releases/download/${version}/gst123-${version}.tar.bz2";
> +    sha256 = "sha256-ThE7Us1ZGNjrsG8DkdL3NXk9s6bcW6F3+krghRnJzAQ=";
> +  };

Usually it is not a good idea to rely on `.git`, since it is not a really stable interface.
Also, for us on Nixpkgs, it introduces too much impurity.

There are some flags we pass for those rare cases when `.git` is really needed, tho.
