From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gst-plugins-base: enable graphene and re-enable gstgl on aarch64-darwin
Date: Sun, 26 Mar 2023 23:42:15 +0000
Message-ID: <223248.c1484277184@nixpkgs.nixlore.dev>
In-Reply-To: <223248@nixpkgs.nixlore.dev>
References: <223248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223248#issuecomment-1484277184
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well it looks like although the original issue that the comment mentions is no longer present, it doesn't actually work without the darwin SDK bump and trying to build with a newer SDK than default for `stdenv` seems non-viable

So until the x86_64-darwin SDK gets bumped, I guess we'll just leave gstreamer-gl disabled on x86_64-darwin for now (but it seems fine enabled for aarch64-darwin)

When I make the gst-plugins-rs PR, I'll just have it disable the specific plugins that depend on gstreamer-gl (and have it hacky-patch it out of meson.build) and make a TODO note to revisit after the darwin SDK bump
