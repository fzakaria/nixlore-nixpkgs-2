From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit unable to handle repositories at `file:///` URLs
Date: Tue, 22 Feb 2022 14:14:46 +0000
Message-ID: <161282.c1047839475@nixpkgs.nixlore.dev>
In-Reply-To: <161282@nixpkgs.nixlore.dev>
References: <161282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161282#issuecomment-1047839475
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say this is intended — nixpkgs fixed output derivations are allowed to access the network, but not the local file system, since there is no good reason for nixpkgs itself why they should. For your purposes, I'd recommend using `builtins.fetchGit` which can fetch local repositories, e. g. `builtins.fetchGit /home/savanni/src/fluent-ergonomics` should do what you want exactly (passing a rev should also be possible).
