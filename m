From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] meson: 0.57.1 -> 0.60.3, gst-plugins-base 1.18.4 -> 1.18.5
Date: Sat, 11 Dec 2021 19:41:00 +0000
Message-ID: <144779.c991762127@nixpkgs.nixlore.dev>
In-Reply-To: <144779@nixpkgs.nixlore.dev>
References: <144779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144779#issuecomment-991762127
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream meson did fix the ldconfig during cross build issue in https://github.com/mesonbuild/meson/pull/9708. However, I think we should keep the patch that disables it entirely because it can sometimes be slow and provides no benefit on NixOS. Even if it only costs a few seconds that will still add up over the many packages Hydra builds.
