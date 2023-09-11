From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.streamLayeredImage causing overeager layer invalidation due to mtime
Date: Mon, 11 Sep 2023 01:17:11 +0000
Message-ID: <254421.c1713014080@nixpkgs.nixlore.dev>
In-Reply-To: <254421@nixpkgs.nixlore.dev>
References: <254421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254421#issuecomment-1713014080
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@daniel-sampliner Thanks for the issue!

So, as you deduced, that `created` field affects two things:

* The "Created" field on the image metadata
* `mtime` of the files inside the layers.

The latter causes the sha256sum's of the layers to change (as expected). I believe your issue can be solved if we split those fields to two:

* `created`: "created" field on the image metata
* `mtime`: modification times of the files inside

So you could set `mtime` to a constant value and changes on `created` won't invalidate the images. And if we make `mtime` default to `created`, this would be a backwards compatible change.

@daniel-sampliner , do you think this is a fair assessment of the problem? Would it solve your issue?
