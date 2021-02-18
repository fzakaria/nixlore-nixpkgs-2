From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error: ipfs repo needs migration
Date: Thu, 18 Feb 2021 12:05:31 +0000
Message-ID: <113343.c781296878@nixpkgs.nixlore.dev>
In-Reply-To: <113343@nixpkgs.nixlore.dev>
References: <113343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113343#issuecomment-781296878
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are strong opinions both for automatic migrations and against. Some software will bake migrations right into their primary executable and not even give you a chance. Other software will **not** fail if you don't run a migration and silently introduce strange breaking behavior that can be difficult to diagnose. Some migrations can be awkward to run on NixOS. As you mentioned some migrations are not safe to run without human interaction. Some migration programs aren't idempotent. Some software can damage it's own state if upgraded and run before migrations are executed. And to top it all off, the NixOS module system doesn't give us the ability to easily prevent a service from starting the first time after an upgrade.

In summary this topic is very complex and hasn't been discussed in any public forum in detail. It would be nice if NixOS had a good solution for this in general and promoted standard desired behavior to module authors.
