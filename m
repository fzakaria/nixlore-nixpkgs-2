From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git: sysconfdir is "$out/etc" on Darwin, but "/etc" on all other platforms
Date: Wed, 19 Apr 2023 20:36:10 +0000
Message-ID: <93784.c1515346246@nixpkgs.nixlore.dev>
In-Reply-To: <93784@nixpkgs.nixlore.dev>
References: <93784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93784#issuecomment-1515346246
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just bumped into this issue because I wanted to change the `safe.directory` setting in `/etc/gitconfig` and got very confused when my changes were not picked up. I think we ought to:

1. Change the sysconfdir to /etc on all platforms to limit surprise
2. Patch the `credential_init` git function on darwin [as suggested](https://github.com/NixOS/nixpkgs/issues/93784#issuecomment-664374763) if it really is too much a breaking change. But I would prefer to actually not patch if possible.

@abathur do you have any thoughts on why the keychain helper is very important for the darwin case?

For the most common case (github access), the keychain helper would only really help with https credentials anyways (which are deprecated on github).
