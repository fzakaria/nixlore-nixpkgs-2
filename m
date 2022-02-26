From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logrotate adds bloat to installation media closure
Date: Sat, 26 Feb 2022 23:01:57 +0000
Message-ID: <162001.c1052753778@nixpkgs.nixlore.dev>
In-Reply-To: <162001@nixpkgs.nixlore.dev>
References: <162001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162001#issuecomment-1052753778
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just, wow!
I'm sorry, I didn't expect logrotate to pull so much, I've also just enabled it on alpine for some tight system at work and it didn't pull in anything there so didn't even think of checking... It looks like something else pulls guile on my system anyway :| (pipewire -> libsndfile -> autogen -> guile... a runtime dependency on autogen really?! .. I'm getting sidetracked, back to logrotate)

A few points:
 - in my opinion logrotate doesn't make much sense for install media, logs will "rotate" anyway when it reboots, and few will  be long lived enough to make a dent in wtmp/btmp while they're up.. So I'd probably go for that as a low hanging fruit regardless of the rest
 - even for real systems this is huge, I'm appalled at what I've done! ... although in my case I don't think a simple system mailer needs guile, nor do I think the default logrotate needs a mailer, so there are a few places we could strike. Focusing on logrotate, the package only pulls it in for the default mail command:
`   "--with-default-mail-command=${mailutils}/bin/mail"`
and that could be done in the service configuration if required in my opinion (would require adding a new option to make it easy to use, but nothing difficult:
    - convert the module from extraConfig to "free form" from an attrset
    - check if the 'mail' attribute is set anywhere then pass `--mail ${pkgs.mailutils}/bin/mail` option to service start. Possibly add an extra toggle as well if autodetection fails or they use extraConfig.

That would remove the need for mailutils for most setups including default, and still work for people who need it.
How does that sound?
