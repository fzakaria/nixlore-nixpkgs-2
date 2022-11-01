From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: use acme locations only on port 80
Date: Tue, 01 Nov 2022 23:23:58 +0000
Message-ID: <199033.c1299350396@nixpkgs.nixlore.dev>
In-Reply-To: <199033@nixpkgs.nixlore.dev>
References: <199033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199033#issuecomment-1299350396
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HTTP-01 validation requires a server listening on port 80 to serve the acmeLocation to LetsEncrypt. If you `forceSSL = false`, the assumption is that you aren't serving on port 80 at all, and thus you can't use HTTP-01 validation. This is where the confusion lies I believe - looking over the Nginx module I suppose it's possible to `forceSSL = false` and still have a port 80 listener (via the `listen` option on the vhost submodule).

In an abundance of caution we could keep the acmeLocation where it is to cover this scenario. However, @izorkin, does this PR fix an issue that you encountered or was it only for the sake of clean up?
