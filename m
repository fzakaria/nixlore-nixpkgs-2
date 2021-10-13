From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome ISO: limit exceeded
Date: Wed, 13 Oct 2021 15:35:17 +0000
Message-ID: <141521.c942426978@nixpkgs.nixlore.dev>
In-Reply-To: <141521@nixpkgs.nixlore.dev>
References: <141521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141521#issuecomment-942426978
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we have some tooling to debug this? What was the previous size? I vaguely recall some kind of graph but cannot find it in Hydra at the moment?

I am not aware of any significant dependency changes (other than having two webkit versions due to libsoup ABI changes).

Possible avenues to reducing the closure size:

* https://github.com/NixOS/nixpkgs/pull/114486 to fix `orca` → `gst-plugins-good` → `gstreamer.dev`

	```
	│   → /nix/store/vg5842jas7w6bf8yci428x47azsbq63i-orca-40.0
	│   ├───bin/.orca-wrapped: …ispatcher-0.10.2/bin:/nix/store/ia13i1iw65q7qfq99kmn80rzr0an7ka6-gstreamer-1.18.4-dev/bin:/nix/s…
	│   │   → /nix/store/ia13i1iw65q7qfq99kmn80rzr0an7ka6-gstreamer-1.18.4-dev
	│   ├───bin/orca: ….4/lib/gstreamer-1.0:/nix/store/8lv0l9c8qkkmq5rkpgg7b2v0z6y5j6z8-gst-plugins-good-1.18.4/lib/gst…
	│   │   → /nix/store/8lv0l9c8qkkmq5rkpgg7b2v0z6y5j6z8-gst-plugins-good-1.18.4
	│   │   └───lib/gstreamer-1.0/libgstrtpmanager.so: …bit_capacity >> 3))../nix/store/ia13i1iw65q7qfq99kmn80rzr0an7ka6-gstreamer-1.18.4-dev/include/gs…
	│   │       → /nix/store/ia13i1iw65q7qfq99kmn80rzr0an7ka6-gstreamer-1.18.4-dev
	```
