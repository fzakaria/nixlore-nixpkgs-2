From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Sun, 06 Mar 2022 14:29:56 +0000
Message-ID: <162063.c1059972972@nixpkgs.nixlore.dev>
In-Reply-To: <162063@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#issuecomment-1059972972
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd also like to update the test so we print logrotate.conf in case of failure (so user can debug it more easily) but don't have time to update the patch right now, will push a fix tomorrow morning.

I lied! :)

Here's what an error looks like now:
```
logrotate.conf> Logrotate configuration check failed.
logrotate.conf> The failing configuration (after adjustments to pass tests in sandbox) was:
logrotate.conf> -------
logrotate.conf> missingok
logrotate.conf> delaycompress
....
logrotate.conf> -------
logrotate.conf> The error reported by logrotate was as follow:
logrotate.conf> -------
logrotate.conf> error: /tmp/logrotate.conf:23 unknown option 'createdir' -- ignoring line
logrotate.conf> error: /tmp/logrotate.conf:24 unknown option 'createdir' -- ignoring line
logrotate.conf> -------
logrotate.conf> You can disable this check with services.logrotate.checkConfig = false,
logrotate.conf> but if you think it should work please report this failure along with
logrotate.conf> the config file being tested!
error: builder for '/nix/store/9vgk3qg0zc33pbzps09k7bhbdkpn8hip-logrotate.conf.drv' failed with exit code 1;
       last 10 log lines:
       > shred
       > -------
       > The error reported by logrotate was as follow:
       > -------
       > error: /tmp/logrotate.conf:23 unknown option 'createdir' -- ignoring line
       > error: /tmp/logrotate.conf:24 unknown option 'createdir' -- ignoring line
       > -------
       > You can disable this check with services.logrotate.checkConfig = false,
       > but if you think it should work please report this failure along with
       > the config file being tested!
       For full logs, run 'nix log /nix/store/9vgk3qg0zc33pbzps09k7bhbdkpn8hip-logrotate.conf.drv'.
```

I've also added a check for createolddir/createdir replacements (su already was tested in the legacy section, but as that will be removed I've added it as well).

This is all in a new patch to be easier to review for anyone who already did review the code.

Thanks for taking the time to test!
