From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add package paper-note
Date: Sat, 29 Oct 2022 01:30:38 +0000
Message-ID: <198370.rc1008603704@nixpkgs.nixlore.dev>
In-Reply-To: <198370.patch.f80a0993d035@nixpkgs.nixlore.dev>
References: <198370@nixpkgs.nixlore.dev> <198370.patch.f80a0993d035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198370#discussion_r1008603704
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paper-note/default.nix b/pkgs/applications/office/paper-note/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    pkg-config
> +    wrapGAppsHook4
> +    appstream-glib
> +    desktop-file-utils
> +  ];
> +
> +  buildInputs = [
> +    cmake

I don't see anything obvious which requires cmake in the source repository for this app. Does this need to be included? It's unusual to need both meson and cmake (for a project that simple at least).

If so, it should likely be in nativeBuildInputs.
