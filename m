From: "tamara-schmitz" <tamara-schmitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: fix default plugin search paths
Date: Sat, 17 Jun 2023 14:11:59 +0000
Message-ID: <238268.rc1233068524@nixpkgs.nixlore.dev>
In-Reply-To: <238268.rc1233065439@nixpkgs.nixlore.dev>
References: <238268@nixpkgs.nixlore.dev> <238268.rc1233065439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238268#discussion_r1233068524
X-GitHub-Login: tamara-schmitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/default-plugin-search-paths.patch b/pkgs/applications/audio/ardour/default-plugin-search-paths.patch
> @@ -0,0 +1,55 @@
> [...]
> ++	spath.push_back ("/run/current-system/sw/lib/ladspa");
> ++	spath.push_back (path_expand ("$HOME/.ladspa"));
> ++	spath.push_back (path_expand ("$HOME/.nix-profile/lib/ladspa"));
> ++	spath.push_back (path_expand ("/etc/profiles/per-user/$USER/lib/ladspa"));
> + #endif
> +
> + #ifdef __APPLE__
> +--

i am not. this is output from `git format-patch` that the GitHub syntax highlighter is misinterpreting.
