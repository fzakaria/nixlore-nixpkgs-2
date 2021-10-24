From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hasura: 2.0.7 -> 2.0.9
Date: Sun, 24 Oct 2021 12:16:16 +0000
Message-ID: <139621.c950314352@nixpkgs.nixlore.dev>
In-Reply-To: <139621@nixpkgs.nixlore.dev>
References: <139621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139621#issuecomment-950314352
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lassulus Really good to know! I'll try to compose new issues, once I've figure things out.

So far, I can confirm, that graphql-engine server itself seems to work as expected, but the web console has broken UI asset CDN url due to invalid `-` version. I worked around by extracting assets from docker image and configuring the server to use them as in https://hasura.io/docs/latest/graphql/core/deployment/graphql-engine-flags/config-examples.html#run-console-offline-i-e-load-console-assets-from-server-instead-of-cdn The right thing to do is probably build the assets in nixpkgs and wrap the executable. So far, I have never built them myself :see_no_evil:

hasura-cli will be more complex beast. It is not only a go application, but also contains nodejs-based `cli-ext`. That used to be a separately released binary, but now it is somehow bundled with the go-binary and extracted on first launch. Luckily there is now a runtime flag for using it from predefined path, so we might be able to build also that into nixpkgs separately.

To summarize, we'll need to more thing to package:

* build console-assets and wrap hasura-graphql-engine and hasura-cli with path to those assets

* build cli-ext and wrap hasura-cli with the flag pointing to it
