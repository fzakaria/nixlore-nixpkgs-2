From: "kradalby" <kradalby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add headscale module
Date: Fri, 28 Jan 2022 10:20:19 +0000
Message-ID: <157046.c1024076000@nixpkgs.nixlore.dev>
In-Reply-To: <157046@nixpkgs.nixlore.dev>
References: <157046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157046#issuecomment-1024076000
X-GitHub-Login: kradalby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> headscale seems to integrate a letsencrypt client. could we reuse `security.acme` functionality for this, or does it _have_ to run its own client? would be nice to reuse existing modules instead of duplicating that (security-relevant) effort.

headscale offers an _optional_ letsencrypt client. If you omit the options for letsencrypt, it will not use it, so there would be three possibilities for securing your headscale:

1. Use the builtin headscale options, but they are rudimental and requires direct internet access (HTTP-01) challenge
2. Let headscale run on HTTP and use a reverse proxy (with `security.acme`) like Nginx (this is my preferred setup)
3. Use `security.acme` and then do something like:
```
services.headscale = {
  tls.certFile = "${config.security.acme.certs.<domain>.directory}/certfile";
  tls.keyFile = "${config.security.acme.certs.<domain>.directory}/keyfile";
};
```
By default, option 1 is not active, you have to enable it.
