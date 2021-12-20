From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/generic: introduce shellDryRun
Date: Mon, 20 Dec 2021 08:05:45 +0000
Message-ID: <151371.c997686506@nixpkgs.nixlore.dev>
In-Reply-To: <151371@nixpkgs.nixlore.dev>
References: <151371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151371#issuecomment-997686506
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've tried to look for reasons to not have extglob enabled but couldn't find any. I think the only downside is that people might not know about it. Perhaps we should just add something in the release notes ? (no worries if you think it's not worth it).

~The reason you might want extglob disabled in general is if you plan to run arbitrary `sh` scripts that might use extglob syntax without expecting it to glob. This is not the case at all for `writeShellScript`, where the scripts are statically known and can just be written as bash.~

EDIT: But in any case this applies to runtime, not check time. Enabling it at check time has the trade-off that we accept more valid scripts in exchange for also accepting more invalid scripts (if your script uses extglob syntax without enabling extglob, it will build but fail at runtime).

I don't think it's worth mentioning, but I won't stop people from writing release notes.

> One other thing that jumped to mind is that probably failglob should be enabled as well. I understand that this would be breaking behavior so not for this PR, just a thought that came to mind.

Do you mean enabled at runtime (since it wouldn't make a difference at check time)? If so, definitely not in `writeShellScript` (I think we want to keep these functions as agnostic as possible to the kind of shell script they accept), but maybe in the default builder or something?

I don't know if failglob is that useful in practice, given that most globs are passed to commands and most commands fail on non-existent files.

> So all in all, looks good to me.
> 
> Thank you for this!

Thanks for the review!
