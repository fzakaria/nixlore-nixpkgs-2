From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove end-of-life spidermonkey versions (78, 91, 102, 115, 128, 140)
Date: Sun, 22 May 2022 09:03:11 +0000
Message-ID: <157874.c1133851160@nixpkgs.nixlore.dev>
In-Reply-To: <157874@nixpkgs.nixlore.dev>
References: <157874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157874#issuecomment-1133851160
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cjs seems to be the limiting factor. I think libproxy has not been
correctly configuring spidermonkey so it could just be removed as a
dependency and no functionality would change.

91.9.1 is actually the first version I've seen that unequivocally deals
with a spidermonkey defect as the CVE, and unless that was a recent
regression it therefore means clearly insecure EOL versions. It would make
sense to isolate the usage of 78 to dependents that can be confirmed to
require no sandboxing ( or other separation of privileges) and otherwise
mark it insecure?

I have no access to a normal computer this weekend though so I probably
can't try anything ahead of the release.

On Sat, 21 May 2022, 19:07 Janne Heß, ***@***.***> wrote:

> I'd like to remind the people here that branch-off is scheduled for
> tomorrow and depending on how good the staging builds progress, we will
> branch off rather soon.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/157874#issuecomment-1133670526>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAK3LPM7SJT7JS5A5WYHDWTVLEJ37ANCNFSM5NMX6W5Q>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
