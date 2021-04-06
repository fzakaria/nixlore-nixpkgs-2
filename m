From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk-doc + json-glib: fix cross-compilation
Date: Tue, 06 Apr 2021 00:56:36 +0000
Message-ID: <117914.r628320593@nixpkgs.nixlore.dev>
In-Reply-To: <117914@nixpkgs.nixlore.dev>
References: <117914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117914#pullrequestreview-628320593
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that disabling introspection for cross is good idea for now since it makes greater range of packages build.

I think including the gtk-doc changes here is fine, as it was done in order to make json-glib cross-compile. It would be nice to add `assert !isCross` to `gobject-introspection` / `python3.pkgs.pygobject3` so that the apps relying on introspection could fail fast instead of at runtime but that is probably too out of scope.

My understanding of cross-compilation is still somewhat incomplete so I am not really qualified to review that.
