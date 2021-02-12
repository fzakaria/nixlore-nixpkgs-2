From: "limeytexan" <limeytexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: build cargoDeps with `pname`
Date: Fri, 12 Feb 2021 13:37:09 +0000
Message-ID: <112764.c778199583@nixpkgs.nixlore.dev>
In-Reply-To: <112764@nixpkgs.nixlore.dev>
References: <112764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112764#issuecomment-778199583
X-GitHub-Login: limeytexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, if we are breaking all Cargo vendoring hashes anyway, we should probably decide if we want to use `pname` at all. It's a bit strange that the output is dependent on the name at all, rather than just the content hash, and removing `pname` would also bring it in line with the defaults of some other frequently-used fetchers (`fetchzip, fetchFromGitHub, fetchFromGitLab, etc.).

That's actually where my effort started - by dropping `name` from the `fetchCargoTarball()` invocation attrset entirely - but then the discussion in  #85703 seemed to indicate that having the "name" in the package was in general preferable to having them all called `cargo-deps-vendor.tar.gz`. With that I thought that replacing `name` with `pname` would be the smallest change to achieve what I need, and figured that this was the proposal that would be most likely to succeed. I don't actually mind which way to go, but I do need to know which way it _will_ go because I'd like to get on with rebuilding our copy of nixpkgs with this update.

If you would like me to update the patch once again to drop the `name` entirely just say the word and I'll regenerate those checksums once again while the process is fresh in my mind!  :+1:
