From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS modules: Add mkSuperOptionAlias and mkForEachSubModule.
Date: Mon, 17 Jan 2022 15:18:37 +0000
Message-ID: <152785.c1014654356@nixpkgs.nixlore.dev>
In-Reply-To: <152785@nixpkgs.nixlore.dev>
References: <152785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152785#issuecomment-1014654356
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra, except for my unrealistic proposal where "supermodules" would be integrated into the system automatically, they don't actually allow the submodule itself to modify the system config.
The regular, non-submodule, "system-level" module is still responsible for setting system level configuration. What we're discussing is providing means to make this easier, as having access to both module and submodule scope simultaneously is convenient, especially when writing modules that allow multiple instances of a service.

Regarding POLA, this can be a useful guide, but not a necessary one, as we do not need to treat those modules as adversarial. Services, as they exist in NixOS and its siblings, are already fully allowed to set any system configuration. This is what makes NixOS convenient and powerful, with cross-service functionality like ACME as a prime example.

> For instance, the postgresql module can change my window manager settings.

Yet, it doesn't. We can trust the postgresql module to do the right thing.

I'd be interested in a different configuration model where POLA applies within the configuration manager, but this would be a research project, not an incremental improvement to a tangential PR.

> (e.g. a "system service" submodule type that can declare a systemd unit but can't mess with the global system configuration). But obviously that depends on submodules not being able to modify the parent configuration.

Submodules are all of the same type, as far as the module system is concerned. I think you mean a set of new options like `restricted.services.<name>.x`, I can see that work. We can easily have imports at the submodule level too (esp with `submoduleWith`). If this is what you're thinking of, please create an issue where this can be discussed separately.

Again, this is possible both before and after this PR. Applying "supermodule" configuration automatically is definitively off the table. This PR can continue with the goal of making the already common module+submodule logic a little easier to write.
