From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgtkflow: split into 3 separate derivations
Date: Sat, 01 Oct 2022 19:07:21 +0000
Message-ID: <193697.c1264456021@nixpkgs.nixlore.dev>
In-Reply-To: <193697@nixpkgs.nixlore.dev>
References: <193697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193697#issuecomment-1264456021
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could also move libgflow into `subprojects/` and [declare the dependency object](https://mesonbuild.com/Subprojects.html#a-subproject-example) there. Then you could use a single `dependency(f'libgflow-{gflow_dep_api}', fallback: ['libgflow', 'libgflow_dep'])` to handle both system-wide and in-tree gflow dependency. Unfortunately Meson requires this rigid structure to be able to do that.

Or even further, make all three of the libraries separate subprojects like [GStreamer does](https://gitlab.freedesktop.org/gstreamer/gstreamer).
