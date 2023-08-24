From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parsec-bin: update runtime dependencies
Date: Thu, 24 Aug 2023 15:38:02 +0000
Message-ID: <248744.c1691924132@nixpkgs.nixlore.dev>
In-Reply-To: <248744@nixpkgs.nixlore.dev>
References: <248744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248744#issuecomment-1691924132
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> yeah, at the moment it seems necessary to remove and regenerate ~/.parsec if binaries change at all, would be nice if this wasn't required

It [does use LD_LIBRARY_PATH](https://github.com/NixOS/nixpkgs/blob/6cbba87da11bd5c5fec58941cee96959469b7926/pkgs/applications/misc/parsec/bin.nix#L66-L68) and does not patch the files downloaded into `~/.parsec`, so that generally shouldn't happen (`strings ~/.parsec/* | grep -F /nix` should indeed only produce log entries if anything at all)

It does seem possible that the original/old dylib from the `.deb` that gets copied from `share/parsec/skel` in the nix store is patched though (it really shouldn't be), then if a user lacks internet access to update it to an unpatched dylib (does `parsecd` not perform the update before loading the dylib? I assumed it checks for updates before launching but it may use the dylib to get an update url or something for all I know), then performs a new switch+gc, it could feasibly get stuck? *If* it does update first, that should be a mostly-impossible scenario (did the user check if the permissions on the folder were broken maybe and preventing it from updating? Or maybe a firewall was blocking the update?)

Either way, `share/parsec/skel` should be in an autopatchelf blacklist or something, only the main binary needs patching as long as it's run with the wrapper script.

EDIT: done!
