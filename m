From: "fooker" <fooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: Do not remove headers while proxying
Date: Sun, 18 Oct 2020 13:34:58 +0000
Message-ID: <100708.c711168970@nixpkgs.nixlore.dev>
In-Reply-To: <100708@nixpkgs.nixlore.dev>
References: <100708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100708#issuecomment-711168970
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Indeed, a client could tell the server that it accepts a certain encoding, but what would never reach the upstream. Why would an upstream application then use compression?

My specific use-case is OctoPrint. They can serve already gzipped asset bundles if the encoding is enabled. If the encoding is not set, the decompress the bundle on the fly and serve it uncompressed - resulting in a higher load and response time.

> I'm not an nginx expert, but couldn't nginx handle the `Accept-Encoding` header itself and that is why we decide not to pass it to the upstream?

AFAIK, proxy requests will not be compressed in default config. There is `gzip_proxied ` to enable that. In this case nginx will inspect the header and forward it. If the content is already returned compressed from upstream, it will be served as is. If it is uncompressed, nginx will compress it.
