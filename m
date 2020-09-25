From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gstreamer 1.18.0: Build documentation?
Date: Fri, 25 Sep 2020 16:30:35 +0000
Message-ID: <98769.c699027558@nixpkgs.nixlore.dev>
In-Reply-To: <98769@nixpkgs.nixlore.dev>
References: <98769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98769#issuecomment-699027558
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like maybe it is not installed intentionally:

https://gitlab.freedesktop.org/gstreamer/gstreamer/-/blob/e9c99c05ae99aaeb5851524cf5ff9c2eaa4ad902/docs/meson.build#L143

The `hotdoc.generate_doc` calls below are defaulting to `install: false` too if they behave like most other Meson targets. The [module documentation](https://mesonbuild.com/Hotdoc-module.html) is unclear – “Generates documentation using hotdoc and installs it into `$prefix/share/doc/html`.” sounds like it is installed by default but the example still shows explicit `install: true`, which would suggest the opposite.
