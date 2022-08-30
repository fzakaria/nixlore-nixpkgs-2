From: "PhilippWoelfel" <PhilippWoelfel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: oauth2_proxy systemd service needs dependency on network-online.target
Date: Tue, 30 Aug 2022 07:59:57 +0000
Message-ID: <188764.c1231299266@nixpkgs.nixlore.dev>
In-Reply-To: <188764@nixpkgs.nixlore.dev>
References: <188764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188764#issuecomment-1231299266
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In theory, adding `network-online.target` to `after=` and `wants=` seems to be the right solution. At least that's my understanding from the documentation, and it fixes the `network is unreachable` error message from my first post.

But it's difficult to test. On my own server, oauth2_proxy now fails most of the time with
```
ERROR: Failed to initialise OAuth2 Proxy: error intiailising provider: could not create provider data: error building OIDC ProviderVerifier: could not get verifier builder: error while discovery OIDC configuration: failed to discover OIDC configuration: unexpected status "502": <html>
```
I suspect that's because it's trying to get OIDC information from my Keycloak server, which is not fully available at that time. Unfortunately, the problem even occurs if I add `keycloak.service` to `after=` and `wants=`.

I don't mind creating a PR that adds `network-online.target` to `after=` and `wants=`, but are we sure it's the right solution?
