From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: improve rid handling
Date: Wed, 12 Oct 2022 05:28:21 +0000
Message-ID: <194276.c1275608594@nixpkgs.nixlore.dev>
In-Reply-To: <194276@nixpkgs.nixlore.dev>
References: <194276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194276#issuecomment-1275608594
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This now includes an update to all dotnet lockfiles (and a script to reproduce this).  Everything fetches without changes and builds on the last two commits.

I'd remove this script:
1. It's not extensible - new packagers will probably not know to add their package to this script
2. It encourages global recreation of lockfiles that creates huge PRs. We should instead be looking into ways to make changes to core functions independent of lockfiles, or at least backwards compatible.
