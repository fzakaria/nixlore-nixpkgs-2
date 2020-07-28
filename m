From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roon-server: revamp
Date: Tue, 28 Jul 2020 16:32:49 +0000
Message-ID: <93715.c665143762@nixpkgs.nixlore.dev>
In-Reply-To: <93715@nixpkgs.nixlore.dev>
References: <93715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93715#issuecomment-665143762
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat It's being handled by the autoPatchelfHook.

@eljojo 
> how this goes about solving the zlib issue? 

The original Nix code was a bit "traditional" in that it manually tried to patchelf binaries, and so missed patchelf-ing zlib into the mono runtime. My changes uses the `autoPatchelfHook` as opposed to manually calling `patchelf`. What this effectively does is scan all ELF binaries for libraries and automatically patchelf the correct `rpath`s in. Thus not only the `zlib` issue you had is fixed, but also the `alsalib` issue I had, and any other new dynlinked dependencies Roon might add in the future.

> any guidance on how to run this on my local NixOS? 

You can add it in an overlay, but i think you'd benefit from going to `#nixos` on freenode for more interactive help on how to set those things up
