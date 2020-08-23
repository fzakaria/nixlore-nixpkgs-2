From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwebengine: fix build for darwin
Date: Sun, 23 Aug 2020 05:07:02 +0000
Message-ID: <95826.c678730102@nixpkgs.nixlore.dev>
In-Reply-To: <95826@nixpkgs.nixlore.dev>
References: <95826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95826#issuecomment-678730102
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl thank you, I tried it but after cherry-picking to the head of that branch, `qtwebengine` doesn't build because `qtbase` does not build: 😢 

```
Qt is now configured for building. Just run 'make'.
Once everything is built, you must run 'make install'.
Qt will be installed into '/nix/store/sd1f5wr2j54wcmjf6p9pl815jvp4bz9d-qtbase-5.12.7'.

Prior to reconfiguration, make sure you remove any leftovers from
the previous build.

Project ERROR:
Could not resolve SDK product version for 'macosx'.
```

I don't have time to investigate right now but looks like porting this to stable would require some other changes to be cherry-picked.
