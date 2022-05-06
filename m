From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamermm: 1.10.0 -> unstable-2022-05-03
Date: Fri, 06 May 2022 20:43:49 +0000
Message-ID: <171274.c1119995039@nixpkgs.nixlore.dev>
In-Reply-To: <171274@nixpkgs.nixlore.dev>
References: <171274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171274#issuecomment-1119995039
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would you mind better motivating this choice?
> 
> > i wanted all 11 commits since 1.10.0

generally

* i prefer a fixed master over a buggy stable
* building from git source makes it easier for nixpkgs users to build a custom git version

specifically, looking at [the commits](https://gitlab.gnome.org/GNOME/gstreamermm/-/commits/master)

edit: [diff from 1.10.0 to master](https://gitlab.gnome.org/GNOME/gstreamermm/-/compare/1.10.0...master?from_project_id=1641)

1. [Gst::BaseTransform: fix copy_metadata_vfunc memory leak](https://gitlab.gnome.org/GNOME/gstreamermm/-/commit/4d1efb14d2e99b7525f222a561bb1eb9f4576026)
   * fixing a memleak sounds important
1. [Gst::BaseTransform: pass writable buffer to transform_ip function](https://gitlab.gnome.org/GNOME/gstreamermm/-/commit/3f5fe44d45f4c2cefd0731bbd874a9bc9ae2dc5c)
   * bugfix - also important
1. [Gst::AudioBaseSink: increase refcount of returned buffer in create_ring_buffer()](https://gitlab.gnome.org/GNOME/gstreamermm/-/commit/20090e4db48fa30e193be2637e881add4cb6d3d4)
   * looks like a bugfix
1. [Remove the trailing semicolon in videoinfo.hg, to get rid of double semicolons...](https://gitlab.gnome.org/GNOME/gstreamermm/-/commit/93f7245b7670fac45d9377bb36478927a742d0d1)
   * cosmetic
1. [Change the parameter names of constructors, to prevent member shadowing in value.hg.](https://gitlab.gnome.org/GNOME/gstreamermm/-/commit/48db78d7af05eea162128424b6051975a64813b9)
   * looks like a bugfix
1. [Change the parameter names of constructors, to prevent member shadowing in iterator.hg](https://gitlab.gnome.org/GNOME/gstreamermm/-/commit/757d06faa5e94b55f090edce962a7b4a82a9b38a)
   * looks like a bugfix
1. [Replace Bugzilla by Gitlab URL in DOAP file](https://gitlab.gnome.org/GNOME/gstreamermm/-/commit/5d60ceb1940a4ebe13c786a26710861df1bf9b9e)
   * cosmetic
1. [Fix build against glib 2.68](https://gitlab.gnome.org/GNOME/gstreamermm/-/commit/37116547fb5f9066978e39b4cf9f79f2154ad425)
   * bugfix. hard requirement to fix build
