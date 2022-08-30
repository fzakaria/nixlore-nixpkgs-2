From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust-cbindgen: package is not reproducibile
Date: Tue, 30 Aug 2022 16:33:01 +0000
Message-ID: <188988.c1231901966@nixpkgs.nixlore.dev>
In-Reply-To: <188988@nixpkgs.nixlore.dev>
References: <188988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188988#issuecomment-1231901966
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have never worked on reproducibility, so I'm not sure where to start.

The start is typically something like `nix-build --check --keep-failed '<nixpkgs>' -A rust-cbindgen`. When that fails it will leave behind both 'versions' of the built artifact. Then you can compare these with tools like `diffoscope`.

After that it depends on the changes you find ;). I'm not too familiar with Rust yet, so I'm not sure where to start either. I think it is interesting that `readelf --wide --decompress --hex-dump=.strtab {}` shows `4core3ptr79drop_in_place` in both variations but at different locations. I would be interested to see whether `​5alloc5alloc8box_free` is completely missing 'on the left', or that it is just moved around as well.

Unfortunately I think I saw `nix-build --check` fail earlier, but after adding `--keep-failed` I haven't been able to capture a mismatched build anymore :/

> I assume you're looking into firefox' dependency chain here?

To be honest I noticed because it popped up at https://r13y.com - looks like it indeed came in via spidermonkey before 15cdfd5e31f13e621fd8fa54a41a06ff3e984090 - so perhaps it's not urgent anymore for the installation image, but it would still be nice ;).
