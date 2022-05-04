From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamermm: 1.10.0 -> unstable-2022-05-03
Date: Wed, 04 May 2022 16:07:19 +0000
Message-ID: <171274.rc865017019@nixpkgs.nixlore.dev>
In-Reply-To: <171274.rc864802335@nixpkgs.nixlore.dev>
References: <171274@nixpkgs.nixlore.dev> <171274.rc864802335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171274#discussion_r865017019
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/gstreamermm/default.nix b/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
> @@ -1,26 +1,63 @@
> [...]
> -    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
> -    sha256 = "0q4dx9sncqbwgpzma0zvj6zssc279yl80pn8irb95qypyyggwn5y";
> +  src = fetchFromGitLab {
> +    # https://gitlab.gnome.org/GNOME/gstreamermm
> +    domain = "gitlab.gnome.org";
> +    owner = "GNOME";
> +    repo = "gstreamermm";
> +    # https://gitlab.gnome.org/GNOME/gstreamermm/-/merge_requests/5

nitpickery ... also, patches would bloat nixpkgs

> But in fact, this seems to still be waiting for review and merge into the upstream repo.

yeah. why should we wait? upstream is an old project, maintainers are not responsive

edit: imho the fix is trivial, and at least the build is working
i have not-yet tested the runtime
consumers of gstreamermm:
mapmap
subtitleeditor
obs-studio
