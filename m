From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk-doc + json-glib: fix cross-compilation
Date: Wed, 07 Apr 2021 19:31:42 +0000
Message-ID: <117914.c815170479@nixpkgs.nixlore.dev>
In-Reply-To: <117914@nixpkgs.nixlore.dev>
References: <117914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117914#issuecomment-815170479
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the PR so depsBuildBuild are not used anymore in json-glib. It appears that that was not needed / I couldn't make sense of it. Maybe it's something to look at in the future.

I did have to disable strictDeps again though. It would work when I put pkg-config in depsBuildBuild, but I didn't really understand why that was needed and I couldn't really figure it out together with @Ericson2314. It doesn't seem logical to put pkg-config there, and I can't find that pattern anywhere else in nixpkgs. Somehow when I enabled strictDeps, I got an error that gobject-introspection couldn't be found anymore (even though pkg-config and gobject-introspection are both in nativeBuildInputs).
