From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: use acme locations only on port 80
Date: Sun, 12 Feb 2023 20:24:06 +0000
Message-ID: <199033.c1427124325@nixpkgs.nixlore.dev>
In-Reply-To: <199033@nixpkgs.nixlore.dev>
References: <199033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199033#issuecomment-1427124325
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know it seems petty but these sort of little changes add up. Small changes are how the ACME module has become the monster it is right now. I'll be more specific about my problems:

- acmeLocation is [already wrapped in conditionals](https://github.com/NixOS/nixpkgs/blob/532f202b6490c646817796ba09e88c8b7bea74c1/nixos/modules/services/web-servers/nginx/default.nix#L327) to generate nothing in certain circumstances
- There is no problem having the listener + locations on port 80 right now
- Adding extra logic around acmeLocation complicates future refactoring + diagnosing
- The assertion is not actually valid since it is possible to reconfigure the default ACME solving method to use DNS or other mechanisms and avoid the need for a HTTP-01 server in nginx.

As for the smaller change in your last message, that set of conditions is quite confusing with all the negations but I built a truth table to make sense of it:

|onlySSL|forceSSL|hasSSL|!force+!has|!force+!only|explain|
|-|-|-|-|-|-|
|T|F|T|F|F|Only listen on port 443|
|F|T|T|F|F|Force redirect to 443|
|T|T|T|F|F|Only listen 443 + force redirect (impossible combo)|
|F|F|T|F|T|addSSL or enableSSL are true|
|F|F|F|T|T|plain HTTP server|

hasSSL will be true if onlySSL or forceSSL are true, as well as if addSSL or enableSSL are true. Having a conditional pair between forceSSL and hasSSL doesn't make sense.

Alas, this took me 20 minutes to figure out. I don't want regular users to have to go this deep into the nginx SSL configuration to figure out why their acmeLocation stanzas are disappeared and when they should render.
