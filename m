From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {caddy2,h2o}: use hash of path as ETag in Nix store (take 2)
Date: Fri, 16 Jun 2023 10:12:46 +0000
Message-ID: <222354.c1594448480@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354#issuecomment-1594448480
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyway, it sounds like we're close to a solution that works for both projects.

Hey @mholt, sorry I left this hanging for a while. If you'd be happy incorporating the inode number as part of the standard ETag calculation in upstream Caddy and dropping the Last-Modified header for mtime=1 then yes I think that'd work fine for us and we could forgo any patching or extension module. Up to you to decide whether you find the caveat discussed above acceptable: inodes are inherently machine/FS-specific so a cluster of Caddy servers saving the same static content will likely calculate different ETags and therefore have inferior caching behaviour in a load-balanced setup. If you do go down this route I would suggest applying a hash function to the input of (file size, mtime, inode) to generate the final ETag as revealing machine-specific inode numbers could be an information leak.
