From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-icon-theme: fix cross
Date: Mon, 27 Feb 2023 22:03:34 +0000
Message-ID: <217754.c1447180288@nixpkgs.nixlore.dev>
In-Reply-To: <217754@nixpkgs.nixlore.dev>
References: <217754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217754#issuecomment-1447180288
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This package is just an icon set, so all the dependencies are going to be build deps.

> Lets do this to ensure there's no deps

The [Icon Theme Specification](https://specifications.freedesktop.org/icon-theme-spec/icon-theme-spec-latest.html) says that icon themes may inherit from other icon themes as a way to extend them. When parent icon themes are not installed, the look may not be as expected, and some (inherited) icons may be missed. It is natural that an icon theme package depends on its parent icon theme packages. This is assured in many icon packages in nixpkgs.
