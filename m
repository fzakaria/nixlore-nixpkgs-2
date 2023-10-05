From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-studio: symlink libcef instead of copy
Date: Thu, 05 Oct 2023 17:44:27 +0000
Message-ID: <259216.c1749376963@nixpkgs.nixlore.dev>
In-Reply-To: <259216@nixpkgs.nixlore.dev>
References: <259216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259216#issuecomment-1749376963
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering if we can take this opportunity to make the code even simpler— the directory structure being created is the one that libcef originally comes in. Seems a little bit redundant for the libcef package expression to be rearranging its files, only for us to put them back where it found them! Perhaps splitting up the libcef package into two derivations, such that there's an intermediate step where all the files remain unmoved. Probably worth noting that (at least within Nixpkgs) obs-studio is the only consumer of the libcef package, so I'm not entirely sure who or what is benefiting from the rearranged version.

Even if we don't end up touching the libcef package here, I'd still suggest turning the CEF root into another derivation— this should resolve your patchelf woes, since it won't be touched by the hook.
