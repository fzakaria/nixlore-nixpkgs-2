From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: screen unlocking broken by recent pam changes (in most lockers)
Date: Sun, 06 Feb 2022 15:11:15 +0000
Message-ID: <157112.c1030851609@nixpkgs.nixlore.dev>
In-Reply-To: <157112@nixpkgs.nixlore.dev>
References: <157112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157112#issuecomment-1030851609
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a NixOS test that could’ve caught this?

Thanks to @Synthetica9 there is one now: https://github.com/NixOS/nixpkgs/pull/158027
And the Sway test is a channel blocker so this should avoid regressions like this one in the future.

I've verified that it does at least catch this particular regression:

554d2d8aa25b6e583575459c297ec23750adb6cb (a good revision): Test passes.

efeefb2af1469a5d1f0ae7ca8f0dfd9bb87d5cfb (a bad revision): Test fails (timeout):
```
[...]
machine: waiting for failure: pgrep -x swaylock
machine # [  137.559190] unix_chkpwd[1343]: check pass; user unknown
machine # [  137.560995] unix_chkpwd[1343]: password check failed for user (alice)
machine # [  137.564510] swaylock[1327]: pam_unix(swaylock:auth): authentication failure; logname=alice uid=1000 euid=1000 tty= ruser= rhost=  user=alice
[...]
Exception: action timed out after 900 seconds
```
