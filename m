From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: add WORK_PATH to config, fix 1.20
Date: Sun, 23 Jul 2023 12:43:06 +0000
Message-ID: <241497.c1646831396@nixpkgs.nixlore.dev>
In-Reply-To: <241497@nixpkgs.nixlore.dev>
References: <241497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241497#issuecomment-1646831396
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:facepalm: 

Oof... I really feel like being struck my Murphy's law re `gitea` this weekend /o\ 

tl;dr I get the same warning in my logs, so this PR is indeed needed. Please resolve the conflict in `pkgs.forgejo` and let CI run one more time, then we should be good to go with this.

First of all, apologies! Let me explain why I missed this:
* I haven't seen it in the changelogs and with #243883 both the tests and my own instance were operating normally and as I'd expect it and I haven't missed the log-line because of that.
* I misinterpreted the conversation about this issue in #243883 as hard crash of gitea and not as log entry which is why I (wrongly) assumed this issue to be resolved. Considering the "there may be bugs" warning we should definitely fix it. Also, I assumed a noticeable problem because I got bitten by a different settings issue as well (`CHUNKED_UPLOAD_PATH`) so I was fixed on another similar issue.

This is just an explanation, but I won't sugar-coat it, missing that issue was clearly my mistake!

@maddiethecafebabe just to make sure I'm not misunderstanding you: currently your `gitea` runs fine and  the only issue you see is this error in the logs, correct? If that's the case (and no other problems can be observed) then it should be OK to await the next channel bump with this PR included (I'm running gitea for almost a week now without any issues). If you don't want to do that - which is perfectly fine of course: do you need assistance with adding unmerged nixpkgs patches to your deployment or can you do that on your own?
