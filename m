From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchNpmDeps: allow package-json.lock symlinks
Date: Thu, 24 Nov 2022 00:35:14 +0000
Message-ID: <201731.c1325804103@nixpkgs.nixlore.dev>
In-Reply-To: <201731@nixpkgs.nixlore.dev>
References: <201731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201731#issuecomment-1325804103
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some testing with this change and it turns out we need to add `--no-save` to the prune command as well, or else it will try to open the lock file read-write (which obviously won't work if it's linked or copied from store without changing perms)

Otherwise this does seem to work as intended and I think it's probably not a bad idea

@SuperSandro2000, can you also adjust this line to pass `--no-save` after `--omit dev`? (you'll need to rebase so that it doesn't add merge conflicts)

https://github.com/NixOS/nixpkgs/blob/42aae6fa748a41ced37373fc6d914de512658178/pkgs/build-support/node/build-npm-package/hooks/npm-install-hook.sh#L30
