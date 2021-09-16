From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide NSS modules globally, make nscd unnecessary
Date: Thu, 16 Sep 2021 19:35:24 +0000
Message-ID: <138178.c921189572@nixpkgs.nixlore.dev>
In-Reply-To: <138178@nixpkgs.nixlore.dev>
References: <138178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138178#issuecomment-921189572
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs a bit more testing by more people, and I'm not entirely convinced if we should set `LD_LIBRARY_PATH`, or bake that as a lookup path into glibc.

The disadvantage with `LD_LIBRARY_PATH` is (IIRC) that it won't propagate to systemd units, so we'd need to manually add it to any systemd service file possibly doing NSS lookups.
