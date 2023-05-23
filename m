From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {caddy2,h2o}: use hash of path as ETag in Nix store (take 2)
Date: Tue, 23 May 2023 00:22:58 +0000
Message-ID: <222354.c1558261811@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354#issuecomment-1558261811
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Writing some code to look through `caddy adapt` output for configurations that look like they might be serving `/nix/store` contents without any directives modifying the `Last-Modified` header does strike me as it ought to be a reasonably straightforward addition to the NixOS module for caddy.

I think it could (hopefully) be simpler than this: unconditionally inject a module that does the same path resolution logic the current patch does and have it set/delete the ETag and Last-Modified headers appropriately. Presumably people could override the headers on top of that in their configuration if needed.

So, in terms of what we're looking for from Caddy, we just need a way for a Caddy module to hook into the filename/stat info that `fileserver` is going to serve so we can determine whether or not it's in the Nix store and override headers appropriately. A way to ensure that module is injected by default would also be useful (something like patching a list in the Caddy source would be okay; we'd be happy to maintain a minimally-invasive patch like that), but we can possibly get away without and just use our own logic at the NixOS level to detect whether the configuration is serving static files or not and inject the Caddy module appropriately.

The current approach in this PR patches the `fileserver` code directly, which is quite invasive: https://github.com/NixOS/nixpkgs/blob/2a3ac2fbfb23b78181556e61410c0b0fba4d639a/pkgs/servers/caddy/nix-store-etag.patch. The hope is that we can replicate that with a Caddy plugin. (You can think of the Nix store as being like a content-addressed store like IPFS (though there are caveats to that), which is why the mtime is useless but we can still generate a useful ETag ourselves.)
