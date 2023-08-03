From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/default.nix: accept build and host arguments
Date: Thu, 03 Aug 2023 00:48:27 +0000
Message-ID: <246690.r1560011489@nixpkgs.nixlore.dev>
In-Reply-To: <246690@nixpkgs.nixlore.dev>
References: <246690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246690#pullrequestreview-1560011489
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Unfortunately this is a change in the wrong direction, which makes the use of NixOS less declarative and harder to learn.

This is based on a couple of observations
1. The command line interface isn't declarative. You write something, something happens and then what you wrote is gone.
2. Declarative doesn't just imply things like pure functions and hermeticity, but also composition. CLI arguments don't compose with modules, unless you bridge them generically, which I wouldn't recommend because of (1).
3. All additions are a liability and a burden on new users. Let's keep it simple. As the author of the comments in `eval-config.nix` puts it:
   > system can be set modularly, would be nice to remove, however, removing or changing this default is too much of a breaking change.

4. Functions also ruin composition and are therefore not declarative. (Like (2) but without the difference in modality)

Instead I suggest we double down on declaring things in files.

Nowadays the platforms are configured automatically in `hardware-configuration.nix`, so even non-flake users could use `system = null;`...

If you want to compile a configuration using a builder of a different platform, you _should_ specify it in your configuration file, because it is a significant change that you should track in a file! Many packages are a bit different when cross compiled due to various shortcuts that had to be taken in those package definitions. Notably almost all packages won't run any tests. In other cases, generated docs or completion scripts will be missing.

Finally, there's a learning benefit. Instead of learning CLI flags, we teach users to use options, empowering them to make other changes without burdening them with unnecessary learning material.

I suggest we deprecate the `system` parameter instead. (and remove `build`, `host`, and `lib`)
