From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $SOURCE_DATE_EPOCH is always 1 if `src=` points to a local directory
Date: Wed, 10 Feb 2021 16:43:08 +0000
Message-ID: <112595.c776846807@nixpkgs.nixlore.dev>
In-Reply-To: <112595@nixpkgs.nixlore.dev>
References: <112595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112595#issuecomment-776846807
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kvtb It is not the `src` that puts things into the nix store. It happens whenever you are trying to interpolate the path object (in this case `./dev/directory`) into a string or derivation. So this behaviour has nothing to do with nixpkgs, it is a Nix thing. I'm not sure if paths in Nix store are allowed to have specific timestamps, they should be stripped when transferred as NAR archives.
