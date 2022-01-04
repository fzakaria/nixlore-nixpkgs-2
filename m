From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] [staging] fetchFromGitHub: name source with content intristic to the value
Date: Tue, 04 Jan 2022 17:07:41 +0000
Message-ID: <153386.c1005007883@nixpkgs.nixlore.dev>
In-Reply-To: <153386@nixpkgs.nixlore.dev>
References: <153386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153386#issuecomment-1005007883
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Drawback is that if you fetch the same tarball via another method, you'll get a different hash.

Unless I'm missing something, fetchFromGitHub doesn't store a tarball in the nix store, it's an unpacked directory. If you were trying to compare the directory to the archive, you wouldn't expect the two to be the same, as one is flat, the other is recursive.

> Ideally derivation name wouldn't be part of the hash, but here we are today.

In the vast majority of cases, there's only one source so there's not much in terms of alignment issues.

From a user perspecitve, it's nice to know what's going on as well. Only having hashes does remove the user from the intent.
