From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/public-inbox: fix incorrectly restrictive option type
Date: Mon, 26 Dec 2022 22:27:19 +0000
Message-ID: <207693.c1365489750@nixpkgs.nixlore.dev>
In-Reply-To: <207693@nixpkgs.nixlore.dev>
References: <207693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207693#issuecomment-1365489750
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tazjin, thank you for spotting this, just a nitpick: would you agree to simplify the comment by just listing examples of supported options, I think that would be easier to understand.
Something like:
```nix
# Support both global options like `services.public-inbox.settings.publicinbox.imapserver`
# and inbox specific options like `services.public-inbox.settings.publicinbox.foo.address`.
```

We should also add explicit types/description for the current options (eg. `imapserver`), but this is obviously not a blocker for merging the fix in this PR.

Side note, as you can see `services.public-inbox.settings.publicinbox.foo.address` is normally set through `services.public-inbox.inboxes.foo.address`. The existence of `services.public-inbox.inboxes` is mostly historical, it just deviates from public-inbox's expected config by introducing a `description` option. I guess it would be cleaner to alias it to `services.public-inbox.settings.publicinbox`, but it's low priority for me.
