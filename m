From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: error out if $mountPoint has bad permissions
Date: Fri, 19 Jun 2020 03:15:59 +0000
Message-ID: <90431.c646412071@nixpkgs.nixlore.dev>
In-Reply-To: <90431@nixpkgs.nixlore.dev>
References: <90431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90431#issuecomment-646412071
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated per your comment, good catch.

I'm not totally sure this is the right place to include this logic though.

One other option that might be able to help would be for the `nix` command to have some `test-sandboxed-build` or `verify-store-access` or something, which would effectively do the seccomp + user-namespace stuff `nix build` does now, but just verify it would be able to write a file.

Alternatively, it's possible we could build a trivial expression somewhere early in `nixos-install` in order to give a more useful error early on.
