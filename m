From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.installer.*: disable documentation
Date: Sun, 15 Jan 2023 16:26:04 +0000
Message-ID: <210930.c1383192907@nixpkgs.nixlore.dev>
In-Reply-To: <210930@nixpkgs.nixlore.dev>
References: <210930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210930#issuecomment-1383192907
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, small systems like that just really struggle with nix in general. nix not doing a GC after eval has finished but before it starts the actual builds exacerbates that problem, but adding GCs seems frowned upon for latency reasons. we've done a lot to reduce memory usage by nix itself but there's only so far you can go when the eval result in the end describes an entire system :slightly_frowning_face: 

checking if/how the manual can be added to the relevant stores would definitely be worthwhile. (can't remember if the manual got built last time we installed a system. it's been a hot minute)
