From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiatracker: init at 1.3
Date: Wed, 09 Feb 2022 23:15:52 +0000
Message-ID: <158645.r878163081@nixpkgs.nixlore.dev>
In-Reply-To: <158645@nixpkgs.nixlore.dev>
References: <158645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158645#pullrequestreview-878163081
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Code looks okay. Build passes & binary works on Linux, but fails on Darwin.

Looks like the QMake script was never tested on Darwin. I haven't tested it locally but try this:

```nix
postPatch = ''
  substituteInPlace TIATracker.pro \
    --replace 'linux:' 'unix:'
'';
```

If that doesn't fix the build on CI I'll look into it on my machine.

---

As a note, do you know about [this fork](https://bitbucket.org/rushjet1/tiatracker/)? Haven't tested it myself but it seems like it has some nice additions.

![Bildschirmfoto von 2022-02-10 00-14-20](https://user-images.githubusercontent.com/23431373/153306535-fe487244-367a-4fad-ad9c-460bc9536e15.png)
