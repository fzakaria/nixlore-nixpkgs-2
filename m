From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamermm: 1.10.0 -> unstable-2022-05-03
Date: Wed, 04 May 2022 17:15:30 +0000
Message-ID: <171274.rc865081411@nixpkgs.nixlore.dev>
In-Reply-To: <171274.rc864802335@nixpkgs.nixlore.dev>
References: <171274@nixpkgs.nixlore.dev> <171274.rc864802335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171274#discussion_r865081411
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

> if we carry "custom" patches I think we should properly document it as such.

that's why i added the comment https://gitlab.gnome.org/GNOME/gstreamermm/-/merge_requests/5 to `fetchFromGitLab`
i can also add `ref = "heads/wip/jtojnar/build-fixes";` but technically, its not needed

> it is a good idea to give people chance to review when it is not my project.

the patch is trivial, build is passing. testing the runtime is on my todo list ...

risk: we merge this today as `unstable-2022-05-03`
and tomorrow upstream merges your patch as `1.10.1`
then we would need 1 more commit to sync with upstream

but i guess that risk is low,
and upstream will take the "usual" weeks and months to merge this
let's wait 2 more days for upstream?
