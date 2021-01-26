From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages: Updates Elm node packages to latest versions.
Date: Tue, 26 Jan 2021 14:35:14 +0000
Message-ID: <110845.c767581907@nixpkgs.nixlore.dev>
In-Reply-To: <110845@nixpkgs.nixlore.dev>
References: <110845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110845#issuecomment-767581907
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a brief looks and to me it seems

1. elm-review removed npm dependecy on binwrap.
2. elm-json is still a dependecy but it's not downloaded on installation but rather when elm-review starts.

The simplest way to solve this is to remove `patchBinwrap` call for elm review. The downside is that that way we would let elm-review to fetch it's own elm-json binary and not the one we build as a part of package set.
