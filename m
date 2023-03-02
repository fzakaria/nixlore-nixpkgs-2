From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitea/forgejo: create static gzip and brotli files
Date: Thu, 02 Mar 2023 16:56:46 +0000
Message-ID: <218171.c1452201575@nixpkgs.nixlore.dev>
In-Reply-To: <218171@nixpkgs.nixlore.dev>
References: <218171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218171#issuecomment-1452201575
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd suggest something like `withGzippedArtifacts`/`withBrotliArtifacts` (though I'm wondering if there's an even better choice than *Artifacts.

Can choose this `withPreCompress` option.

> Also, speaking of closure-size: would it be an option to only include the compressed artifacts in the output (of gzip xor brotli) and remove the static files? Most likely not by default, though.

Probably shouldn't delete the files, because if the client does not support compression, there will be a 404 error.
