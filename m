From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd-image: remove implicit profiles/all-hardware
Date: Wed, 30 Jun 2021 04:27:31 +0000
Message-ID: <128532.c871086186@nixpkgs.nixlore.dev>
In-Reply-To: <128532@nixpkgs.nixlore.dev>
References: <128532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128532#issuecomment-871086186
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you describe what is "not compatible" with the all-hardware profile?

To be fair for the most part it was... the fact that I had a config/closure, and only wanted to pull in the SD image generation options to build an image of the system. It felt rather presumptuous of it to set a bunch of options as if I wanted to generate some bloated "installer" image. It certainly was not my intention to create a system that could even remotely be described as "all-hardware" just because I wanted to place it on an SD card?

... but maybe that's my fault for trying to use a module under the "installer/" subdir and the real solution here is to move it to a different name/path without the same connotations? It's generically useful for a lot more than just building an installer image.

> Is it something else than kernel modules causing issues? Am I right to assume further fallout from #78430? See also #109280 for additional discussion.

Hm so the modules were part of it, but so were the firmware options. It all generally made initrd way too large to fit in memory to boot with.
(and yes, most of the modules it adds to the list do not exist)
