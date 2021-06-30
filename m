From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bgpalerter: init at 1.28.1
Date: Wed, 30 Jun 2021 18:04:35 +0000
Message-ID: <115474.c871618054@nixpkgs.nixlore.dev>
In-Reply-To: <115474@nixpkgs.nixlore.dev>
References: <115474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115474#issuecomment-871618054
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't get me wrong. node2nix sucks for many reasons (like the scalability you mentioned) but non of the alternatives where suitable for nixpkgs so far. Here is a issue regarding caching/parallel downloads: [svanderburg/node2nix#181](https://github.com/svanderburg/node2nix/issues/181)

As I mentioned in #128749, the alternative that I proposed does not attempt to Nixify the dependencies or reimplement the fetching. It simply uses the regular language-specific package manager which happens to provide the reproducibility we need.

> Maybe just skip node-packages.nix for now and only update the json...

Sure, I'll let the merger do the generation for now.

(from [linked issue](https://github.com/svanderburg/node2nix/issues/181#issuecomment-696273985))
> Is there a way to force newest versions instead of the first version in the outer layer, assuming that newer versions are better? That should make it deterministic as well.

It's naive assumptions like this that is making `nodePackages` unreliable (please, read my post above). I'm not even sure whether we need to get this in right now since I'll still be using the one in my overlay because the one here in Nixpkgs will break at any moment without notice.
