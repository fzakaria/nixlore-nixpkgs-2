From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cvc5: init at 1.0.0 & symfpu: init at 8fbe139b
Date: Fri, 01 Apr 2022 01:54:17 +0000
Message-ID: <166740.c1085309625@nixpkgs.nixlore.dev>
In-Reply-To: <166740@nixpkgs.nixlore.dev>
References: <166740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166740#issuecomment-1085309625
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please specify gpl3Only or gpl3Plus, if you would :).

symfpu:
Also, convention for packages built from an unofficial or untagged revision (aka no version number), is to set version to "unstable-2022-01-22" or so, where that's the commit date in year-month-day form.

The first "mkdir -p" can be dropped, the second one makes it redundant (that's what the -p flag is for).

Installing everything to a subdir of $out ($out/symfpu) is unusual but without inspection I trust that makes sense for some reason? Not a big deal I don't think, but don't think I've seen that before.

Cvc5:
Please drop the  "with pkgs;", I am on my phone so haven't checked but not sure where "pkgs" even comes from.  Does this evaluate as-is?

Oh, no, probably not.  In all-packages  cvc5 is defined as a callPackage to the cvc4 path (the first line this PR adds to that file).  Change that to cvc5 and let's see where things stand :).

Thanks for packaging this!

Btw sorry for not doing this as a proper review attached to changes, my client is erroring when I try.  If you have questions or if anything's unclear please let me know!
