From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] proj: 8.2.1 -> 9.0.0
Date: Wed, 23 Mar 2022 19:06:43 +0000
Message-ID: <164879.c1076719560@nixpkgs.nixlore.dev>
In-Reply-To: <164879@nixpkgs.nixlore.dev>
References: <164879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164879#issuecomment-1076719560
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At first glance, it's totally unclear to me what could be causing that.

If you change https://github.com/NixOS/nixpkgs/pull/164879/files#diff-ea61b58bcec284bd8187f4720c507ae458ff8dd6d67ea3ddd08b9f73d16d3e94R42 to only exclude `invgeod` and not `proj`, does it work then? 

The only reason I suggest that is that the failing test leads with:
`Running /tmp/nix-build-proj-9.0.0.drv-0/source/test/cli/test83 using /tmp/nix-build-proj-9.0.0.drv-0/source/build/bin/proj:`. Perhaps only intel needs proj to be excluded, but M1 needs the rpath fixed there to not crash?
