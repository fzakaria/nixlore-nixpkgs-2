From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrony: Create state directory with correct owner.
Date: Wed, 09 Sep 2020 23:05:23 +0000
Message-ID: <97592.c689868934@nixpkgs.nixlore.dev>
In-Reply-To: <97592@nixpkgs.nixlore.dev>
References: <97592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97592#issuecomment-689868934
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not quite sure I understand. Do you mean that it shouldn't be a problem not running as root because it drops privileges anyways or it shouldn't be a problem to write that file because it is started as root?

Yeah… that was some faulty logic on my part, sorry.

In fact, my `chronyd.service`s do not have `StateDirectory` set, because I'm on 20.03 and it was only introduced by @flokli in f25a301a0a98a96b54b1a221c2dd410a3b32c4f1/#73934.

As for why chronyd runs as root in the first place, they seem to have a check for that, which can be bypassed as such:
```
  chrony = super.chrony.overrideAttrs (oA: {
    configureFlags = (oA.configureFlags or []) ++ [ "--with-pidfile=/run/chrony/chrony.pid" "--chronyrundir=/run/chrony" ];

    postPatch = ''
      ${oA.postPatch or ""}

      substituteInPlace main.c --replace 'LOG_FATAL("Not superuser")' '((void)0)'
    '';
  });
```

Where the `configureFlags` might not be strictly necessary.

With all that said, I'd say we _could_ merge this as a quick fix, but in the long run it would definitely be better to not run this as root, in the first place.
