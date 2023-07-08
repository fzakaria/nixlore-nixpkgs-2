From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notesnook: init at 2.5.7
Date: Sat, 08 Jul 2023 10:15:08 +0000
Message-ID: <209203.c1627057806@nixpkgs.nixlore.dev>
In-Reply-To: <209203@nixpkgs.nixlore.dev>
References: <209203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209203#issuecomment-1627057806
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure why you are doing it this way. Is there a problem with using npx/lerna in nix? Also since this is a monorepo, the packages are heavily interlinked so you'd have to do the above substitution in many places in order for this to work.

Yeah that was a bit of a hacky thing I was doing for testing stuff. We cannot use lerna exactly with our tooling since we only support npm right now and lerna assumes it has internet access (which is not the case in the sandbox, to ensure reproducibility)

> I actually got rid of Lerna in the latest master branch substituting it for using a custom node script. Will that work?

Maybe! I'll take a look sometime in the next few (maybe Tuesday) and report back after some experimentation

We're going to go ahead and merge the binary package for now once @SuperSandro2000's review items have all been addressed (the `pname`/`version` ones are still not addressed) and I'm going to look at working on our tooling enough to make the current state of the notesnook repository work reproducibly with it

Thank you for your patience and cooperation!
