From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {caddy2,h2o}: use hash of path as ETag in Nix store (take 2)
Date: Tue, 23 May 2023 02:50:43 +0000
Message-ID: <222354.c1558423845@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354#issuecomment-1558423845
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't have a real modification time to use (and couldn't alter the stat results on all operating systems; the Nix store is just a normal filesystem). Paths in the Nix store are immutable and look like `/nix/store/<hash>-<name>/...`, where the hash uniquely identifies the process that produced the files, so what the patch does is calculate an SHA-512 over the path to generate an ETag and leave the Last-Modified header blank. We have had an existing patch for nginx along these lines for years, but unfortunately there's no way around supporting it individually in other web servers. The reason the patch looks at the path and mtime is to identify which paths are in the Nix store in the first place.
