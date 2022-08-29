From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Frog cannot launch
Date: Mon, 29 Aug 2022 19:51:53 +0000
Message-ID: <188331.c1230791775@nixpkgs.nixlore.dev>
In-Reply-To: <188331@nixpkgs.nixlore.dev>
References: <188331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188331#issuecomment-1230791775
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``TypeError: gobject `frog+main+Application' doesn't support property `application_id'`` looks like a typelib compiled against an incompatible glib version being loaded or something. Probably because `gobject-introspection` is incorrectly put in `buildInputs` instead of `nativeBuildInputs`, which breaks the setup hooks and ends up in `wrapGAppsHook` not adding `GI_TYPELIB_PATH`, resulting in typelibs being picked up from the environment.
