From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.robomachine: fix by using pyparsing_2
Date: Fri, 29 Sep 2023 18:40:03 +0000
Message-ID: <167678.c1741333332@nixpkgs.nixlore.dev>
In-Reply-To: <167678@nixpkgs.nixlore.dev>
References: <167678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167678#issuecomment-1741333332
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the build was fixed by 8742e41f50277a7353c0ab5b93bf01d42a97f39f, but it also implicitly disabled running the tests? (I can't see any tests being run in the build log.) It's using pyparsing 3.x now, which I presume still breaks the tests (if run) because robomachine is still the same version as when I made this issue.

I saved [this example](https://github.com/mkorpela/RoboMachine#what-does-it-look-like) as `example.robomachine` and ran:

```
$ ./result/bin/robomachine --do-not-execute ./example.robomachine
Exception at line 16
Expected {Re:(' *\n') ^ LineEnd}
line: "${USERNAME}  any of  ${VALID_USERNAME}  ${VALID_PASSWORD}  invalid123  ${EMPTY}"
```

So it looks like 8742e41f50277a7353c0ab5b93bf01d42a97f39f traded build time failure for run time failure. If I go back to e.g. nixpkgs @ release-21.05 that example works fine.

Ping @marsam.
