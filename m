From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfdyndns: 0.0.4 -> 0.2.0
Date: Sun, 10 Sep 2023 21:26:05 +0000
Message-ID: <253732.c1712941354@nixpkgs.nixlore.dev>
In-Reply-To: <253732@nixpkgs.nixlore.dev>
References: <253732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253732#issuecomment-1712941354
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nrdxp one question regarding this package.
Currently, the way the secrets are passed is through an environment variable
```
export CLOUDFLARE_APITOKEN="$(cat '/run/agenix/CLOUDFLARE_API_TOKEN')"
```
so passing an actual secret from agenix will fail.
Do you think we could change the mechanism, so that the binary takes a CLOUDFLARE_APITOKEN_FILE as an env var input ?
then we can just use the LoadCredential mechanism to pass it to the binary.

(on a separate note, we can just use dynamicUser and remove the user and group from the service).

if you are open to the change but not too keen on making it, just let me know.
