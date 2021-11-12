From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] meson: 0.57.1 -> 0.60.3, gst-plugins-base 1.18.4 -> 1.18.5
Date: Fri, 12 Nov 2021 21:03:58 +0000
Message-ID: <144779.c967552406@nixpkgs.nixlore.dev>
In-Reply-To: <144779@nixpkgs.nixlore.dev>
References: <144779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144779#issuecomment-967552406
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay on this, I got distracted and there was an upstream change to meson that required updating one of the patches (I'll annotate that in case anyone wants to review that).

Also, there is a pretty big change in meson 0.60; unknown options passed to `meson configure` and `meson setup` are not fatal. Options that are intended to be deprecated now should be configured as such in the `meson_options.txt`.

Practically this means that a lot more projects are going to break because it's been a common problem that packages accumulate meson build options more than we remove old/non-existent options. This means that this change will help us clean up a lot of packages but it also is going to be more hydra failures to fix even if the process is straightforward.
