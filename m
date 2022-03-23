From: "tylerlevine" <tylerlevine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slack fails to install on Mac OS Monterey
Date: Wed, 23 Mar 2022 04:47:02 +0000
Message-ID: <163643.c1075910333@nixpkgs.nixlore.dev>
In-Reply-To: <163643@nixpkgs.nixlore.dev>
References: <163643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163643#issuecomment-1075910333
X-GitHub-Login: tylerlevine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I figured out the problem.

`/usr/bin/defaults` writes to `~/Library/Preferences/com.tinyspeck.slackmacgap.plist`, but this isn't accessible to the user running the `installPhase` script (`_nixbld1`).

```
$ ls -lah ~/Library/Preferences/com.tinyspeck.slackmacgap.plist
-rw-------@ 1 tyler  staff    68B Mar 22 21:35 /Users/tyler/Library/Preferences/com.tinyspeck.slackmacgap.plist
```

I'm able to reproduce the problem now if I try to run the `/usr/bin/defaults` command as that user.

```
sudo -u _nixbld1 /usr/bin/defaults write com.tinyspeck.slackmacgap SlackNoAutoUpdates -bool YES
2022-03-22 21:43:34.488 defaults[39020:1835088] Could not write domain com.tinyspeck.slackmacgap; exiting
```

Is there some way to make this file writable by the `_nixbld1` user as part of the `installPhase`? I'll try to do some research on how other packages set property list attributes on darwin to see if there's some other workaround.
