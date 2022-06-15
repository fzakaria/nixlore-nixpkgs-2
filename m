From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haruna: 0.7.3 -> 0.8.0
Date: Wed, 15 Jun 2022 12:52:33 +0000
Message-ID: <171527.c1156434116@nixpkgs.nixlore.dev>
In-Reply-To: <171527@nixpkgs.nixlore.dev>
References: <171527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171527#issuecomment-1156434116
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, the workaround worked. Steps I did:

1. Run haruna from 6616de389ed55fba6eeba60377fc04732d5a207c (my system's current nixpkgs)
2. Fetch this pull request and build the binary
3. `./result/bin/haruna` results in a segmentation fault
4. Delete ~/.cache/kde (since I could not have found anything called haruna in my cache directory, I looked at the times modified and I got lucky with my guess)
5. `./result/bin/haruna` launches as expected

Also, if I try to load haruna from the older commit, it also fails to run, albeit with a different error,
```
unknown() : QQmlApplicationEngine failed to load component

unknown() : qrc:/qml/main.qml:20:1: "Menus/Global": no such directory
```
However, clearing the same ~/.cache/kde fixes the issue.

Also, also, I repeated the steps on the same machine again after going back to the later commit and it works.
