From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_40_=E2=86=92_41?=
Date: Tue, 28 Sep 2021 07:55:34 +0000
Message-ID: <139144.c928947383@nixpkgs.nixlore.dev>
In-Reply-To: <139144@nixpkgs.nixlore.dev>
References: <139144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139144#issuecomment-928947383
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some probably off-topic note: We just pinned Vala to 0.52 for Pantheon packages that cannot build with 0.54 [in this PR](https://github.com/NixOS/nixpkgs/pull/139163).

> `libvirt-glib` doesn't build with glib > 2.69 on the latest release.

A newbie question: I tried building `libvirt-glib` on this PR and it failed with `G_TYPE_IS_FINAL` not available before 2.70 ([full log](https://gist.github.com/bobby285271/0b896ace8b941dce5b29180227108c2b)). Will `mesonFlags = [ "-Dc_args=-DGLIB_DISABLE_DEPRECATION_WARNINGS" ];` *work* in this case (it does successfully *compile* for me)?

Not sure if these are related: (1) [`GLIB_VERSION_MAX_ALLOWED` set in `libvirt-glib`](https://github.com/libvirt/libvirt-glib/blob/9a34c4ea55e0246c34896e48b8ecd637bc559ac7/meson.build#L521) (2) [Fedora Rawhide is building this with `glib` 2.69.2 +  `gobject-introspection` 1.68.0](https://kojipkgs.fedoraproject.org//packages/libvirt-glib/4.0.0/3.fc36/data/logs/aarch64/build.log) (3) [Add "final" class attribute merge request in `gobject-introspection`](https://gitlab.gnome.org/GNOME/gobject-introspection/-/merge_requests/257) (4) [Add "final" type flag merge request in `glib`](https://gitlab.gnome.org/GNOME/glib/-/merge_requests/1937).

---

Edit: Glad to see the issue has been resolved.
