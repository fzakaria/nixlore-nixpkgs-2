From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Wed, 02 Mar 2022 14:10:21 +0000
Message-ID: <162063.c1056972144@nixpkgs.nixlore.dev>
In-Reply-To: <162063@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#issuecomment-1056972144
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran out of time for tonight but I think this is good for another look.

I've:
 - left paths/extraConfig untouched, and just converting them into the new settings (if you'd like to see the final version without paths/extraConfig planned for next year-ish: https://github.com/martinetd/nixpkgs/commits/logrotate_post_cleanup )
 -  added services.logrotate.settings as an unique bag of settings:
   - if globals is set to true, the block refers to "top level" settings and can be used to configure global options at a given priority
   - otherwise it's a regular files block, with paths taken from attribute name unless set explicitly (I've renamed "path" to "files" as that's the vocabulary used in logrotate man page, and to avoid confusion with the other setting)
   - @Izorkin will be happy that multiple paths now span on multiple lines :)
   - There's also a `configFile` setting to kill everything and replace without using settings at all. I didn't test it, but no reason it wouldn't work?... okay I'll test it

The `checkConfig` check still has the same problems as last time (that is, it runs in sandbox so cannot test as much as it should), if someone has an idea I'd take it. Now I'm thinking about it again, instead of a build time check, the check could be moved in an enabled, oneshot, RemainAfterExit service? That's run in proper environment, be noticeable enough and much better than figuring out logs didn't rotate after a few months. If we do so errors would be reported at configuration switch time. Could probably keep both but that feels overkill...

Lastly, for comparison, the old branch is still available here: https://github.com/martinetd/nixpkgs/commits/logrotate_old_freeform

I'm leaving this as draft because I didn't update descriptions for the legacy compat settings, but that's about all I can think of that's left except maybe moving some code blocks a bit for clarity if required. Please have a look when you have time :)
