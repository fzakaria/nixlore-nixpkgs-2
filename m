From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prisma: 3.11.0 -> 3.12.0
Date: Tue, 05 Apr 2022 15:21:49 +0000
Message-ID: <167353.c1088859486@nixpkgs.nixlore.dev>
In-Reply-To: <167353@nixpkgs.nixlore.dev>
References: <167353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167353#issuecomment-1088859486
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You basically need both packages, `nodePackages.prisma` is the command line utility, and the node library `prisma-client` needs to know where to find the engine files (pointing to the `prisma-engines` in your development environment), and in general nixpkgs don't hold javascript libraries, so you need to do the environment trick for it to work, installing `prisma-client` from npm (as seen in my example).
