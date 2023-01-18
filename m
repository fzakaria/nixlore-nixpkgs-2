From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: add ruby-3.2
Date: Wed, 18 Jan 2023 01:48:02 +0000
Message-ID: <210252.c1386348541@nixpkgs.nixlore.dev>
In-Reply-To: <210252@nixpkgs.nixlore.dev>
References: <210252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210252#issuecomment-1386348541
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also started on this but haven't found the time to finish it, and you can see my efforts on my [ruby-3.2 branch](https://github.com/thefloweringash/nixpkgs/commits/ruby-3.2).

As for the reference to `/build/`, it looks like it's intentionally putting a setting the libdir to the build dir, which is going into the rpath of the encoding modules. This isn't a new change (https://github.com/ruby/ruby/commit/42c6ef00afc0164a2ac11fc344a0b379e14fddf5), so I don't know why it's a problem now. It only seems to be a problem when providing a `BASERUBY`, which IIUC, is only required for cross compilation. Nixpkgs also enables `useBaseRuby` when `useRailsExpress` is on, maybe we can try disabling that and seeing if anything breaks?
