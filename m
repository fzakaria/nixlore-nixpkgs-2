From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/darwin: enable tapi support in cctools
Date: Thu, 20 Aug 2020 16:18:10 +0000
Message-ID: <93912.c677762919@nixpkgs.nixlore.dev>
In-Reply-To: <93912@nixpkgs.nixlore.dev>
References: <93912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93912#issuecomment-677762919
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed this was causing a large amount of extra building in stage 4 by building a full cmake. I've pushed an updated version that avoids this by reusing cmake in stage 4. This change now only introduces a build of libtapi in stage 1 and stage 4. I've attempted to show the changes in [the history of a gist](https://gist.github.com/thefloweringash/a62b9185a82e908c93323257595aefe9/revisions).
