From: "swesterfeld" <swesterfeld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst123: init at 0.4.1
Date: Sat, 12 Aug 2023 14:28:12 +0000
Message-ID: <248105.rc1292328801@nixpkgs.nixlore.dev>
In-Reply-To: <248105.rc1290594353@nixpkgs.nixlore.dev>
References: <248105@nixpkgs.nixlore.dev> <248105.rc1290594353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248105#discussion_r1292328801
X-GitHub-Login: swesterfeld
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

That would break the build because gst123-0.4.0 assumes that it can access .git if it was build from git checkout. Nevertheless I looked at the code that needs .git, and its really legacy code for ChangeLog (which I think is no longer needed since developers usually have history via git), so since I'm upstream developer I'll go with your suggestion and make a gst123-0.4.1 release that doesn't need .git when building from git.
