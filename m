From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/php: prevent the creation of symlinks
Date: Thu, 14 Sep 2023 19:28:51 +0000
Message-ID: <255156.r1627613447@nixpkgs.nixlore.dev>
In-Reply-To: <255156@nixpkgs.nixlore.dev>
References: <255156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255156#pullrequestreview-1627613447
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm thinking this is the wrong approach, I think we should go in the direction of #254817 and use makeWrapper or makeBinaryWrapper instead. That should be easy to use in the loop.

Why is this the wrong approach? A lot of of programs may depend on `__DIR__` or similar to find the files location and include files based on that... which won't work if the file is copied.
