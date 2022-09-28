From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtoxcore: 0.2.17 -> 0.2.18, toxic: 0.11.1 -> 0.11.3, remove libtoxcore_0_1, break tox-prpl
Date: Wed, 28 Sep 2022 20:52:14 +0000
Message-ID: <193251.c1261451843@nixpkgs.nixlore.dev>
In-Reply-To: <193251@nixpkgs.nixlore.dev>
References: <193251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193251#issuecomment-1261451843
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any removal shouldn't be removed when this is backported - `toxprpl` still builds happily on 22.05. If it's unfixably insecure it should be marked with `knownVulnerabilities` instead.

As for unstable, we usually tend to prefer marking a package `broken = true` for a release or so before actually removing it. Removing it when it still built happily in the last release is a bit sudden.

(also, if you _do_ delete it a note should be added to `top-level/aliases.nix`)
