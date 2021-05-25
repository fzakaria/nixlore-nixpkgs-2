From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lispPackages: fix darwin builds
Date: Tue, 25 May 2021 18:50:23 +0000
Message-ID: <124402.c848164552@nixpkgs.nixlore.dev>
In-Reply-To: <124402@nixpkgs.nixlore.dev>
References: <124402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124402#issuecomment-848164552
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cl-fuse`: `gcc` could be passed via overrides, I guess; but there is a bit more of `.so` hardcoding in the CFFI bindings (in `gcc` invocation too, actually)

`cl-mysql`: symlinking might be enough to resolve this… not sure whether `libmysqlclient` is in the different place or CFFI library specification needs fixing.

`webkit`: well, that's indeed not a Lisp topic.

`cl-cffi-gtk-glib`: hmmm. Maybe some system libraries need to be passed? But that's just me pattern matchings things I do not actually understand.
