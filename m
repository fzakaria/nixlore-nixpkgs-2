From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Sun, 28 Nov 2021 15:28:12 +0000
Message-ID: <143134.c981104345@nixpkgs.nixlore.dev>
In-Reply-To: <143134@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#issuecomment-981104345
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Flakebi awesome to see that you came up with an alternative module. Also nice that you got the PAM integration set up. My main use case for kanidm currently is to use it for OIDC, so I didn't really care about PAM, but having it in the NixOS module would be great.

We could work on this together? You could rebase your branch ontop of my on in order to add PAM integration? Then I could pull your commits in. From a first glance you PAM integration looks pretty fine. Only it would probably make sense to also test it in the NixOS integration test.

Edit: Also I like that you put the module into `services/databases`. I think I'll change that for my module as well. Also a good idea to create a module for the client config, even though I'd put them into a separate option `programs.kanidm.settings`. This way we don't have to distinguish between `clientSettings` and `serverSettings`.
