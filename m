From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rz-ghidra, jsdec: init at 0.6.0; rizin-sigdb: init at unstable-2023-02-13
Date: Wed, 09 Aug 2023 06:09:47 +0000
Message-ID: <220885.c1670730017@nixpkgs.nixlore.dev>
In-Reply-To: <220885@nixpkgs.nixlore.dev>
References: <220885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220885#issuecomment-1670730017
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it isn't, extra_prefix is hardcoded at build time, it would be bad to rebuild rizin for each different set of plugins. And of course I could replace it with a fake path much like CA derivations do and then instead of wrapping rizin I could copy the binaries and replace the path within them, but that isn't actually needed anyway because rizin always looks plugins up at a path relative to the binaries if you use a portable build.

Basically it's useless here, and I like wrappers more than copies of binaries anyway.
