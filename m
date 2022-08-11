From: "mgregson" <mgregson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlaplus18: init at 1.8.0
Date: Thu, 11 Aug 2022 18:04:46 +0000
Message-ID: <185499.c1212310594@nixpkgs.nixlore.dev>
In-Reply-To: <185499@nixpkgs.nixlore.dev>
References: <185499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185499#issuecomment-1212310594
X-GitHub-Login: mgregson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! Thank you for taking the time to look this over!

> * why not update the existing package from 1.7.2 to 1.8?

Version 1.8 of TLA+ is [marked as "pre-release" on the official repository](https://github.com/tlaplus/tlaplus/releases/tag/v1.8.0), so I thought it would be better if I  didn't bring everyone else along on the pre-release adventure with me. There are new features in here (eg, the REPL) that are worth making available though.

If the general consensus is that it's better to upgrade the existing package, I'm happy to do that instead.

> * is the alias `tlarepl` for the new `tlc2.REPL` the "official" alias given by other distributions? I am asking because the Nix version of `tlaplus` used to provide aliases that were not the same as what everybody else uses (e.g. `tla2sany` instead of `tlasany`) so I think it would be nice if we made sure everybody uses `tlarepl` (and not another name such as `tlcrepl` for example).

That's a great question. I'm not sure. When I looked around online for other people packaging tools for TLA+ I found very few, especially packaging the 1.8 release where the REPL was introduced. Even the official website only seems to document releases as recent as 1.4.5. The release notes for version 1.8.0 show how to run the REPL by calling into the class directly using `jar` - you can see that on [the screencast found in the release notes](https://asciinema.org/a/3lsDwbmVG0iyZHJ3RbhNycQS0). The one example I found was [this GitHub repository](https://github.com/pmer/tla-bin) that makes wrappers for accessing TLA+ tools from the command line. It uses `tlarepl` as the command to access the REPL, and the pattern didn't seem to deviate too far from the existing commands in the 1.7.2 package.

All that said, I don't have any investment in how we name the command - I just want to use it. If you think `tlcrepl` would be better I'm happy to make that change.
