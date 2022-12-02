From: "GoogleBot42" <GoogleBot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia: Add Reverse Prime Sync
Date: Fri, 02 Dec 2022 04:30:49 +0000
Message-ID: <165188.c1334752178@nixpkgs.nixlore.dev>
In-Reply-To: <165188@nixpkgs.nixlore.dev>
References: <165188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165188#issuecomment-1334752178
X-GitHub-Login: GoogleBot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's quite a few comments on this thread so it's hard to get a good summary.

Basically it's on hold because of a specific crash and I cannot figure out how to fix it.  I know where it crashes but I don't understand why it is happening. It has something to do with the failed lookup of shared lib symbols at runtime despite them being available with other related symbols correctly loaded.

That said, your case is a bit different but I still suspect it might be a symptom of the same issue.  If you could post your Xorg logs it would help understand the issue better.

```nix
{
    services.xserver.logFile = "/var/log/Xorg.0.log";
}
```

Maybe some time I'll try again at fixing the known issue.  I really ran out of ideas though.  I confirmed this issue doesn't happen in PopOS so it's not an upstream problem.
