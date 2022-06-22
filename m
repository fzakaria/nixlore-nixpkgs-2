From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces-scripted: remove network-setup unit if unused
Date: Wed, 22 Jun 2022 14:25:10 +0000
Message-ID: <176379.c1163171243@nixpkgs.nixlore.dev>
In-Reply-To: <176379@nixpkgs.nixlore.dev>
References: <176379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176379#issuecomment-1163171243
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks deploy-rs for me (at least) because "network-local-commands.service" binds to "network-setup.service" and fails to start when the latter does not exist, this is the failure message:
```
Failed to start network-local-commands.service: Unit network-setup.service not found.
```

I also have no idea whether deploy-rs does anything funky wrt profile activation; I think it just runs the activation script?  So not sure why nobody's complained about this yet.

There are also multiple occurrences of `wantedBy`/`partOf`/`before` "network-setup.service" which do not seem to be related to the condition you formulated for "network-setup.service"'s existence.
