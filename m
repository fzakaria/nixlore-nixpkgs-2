From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: notmuch broken on latest unstable
Date: Tue, 12 Jan 2021 17:31:34 +0000
Message-ID: <109092.c758818206@nixpkgs.nixlore.dev>
In-Reply-To: <109092@nixpkgs.nixlore.dev>
References: <109092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109092#issuecomment-758818206
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The compiler gives a warning and the testsuite picks it up -- change makeFlags to `makeFlags = [ "V=1" "TEST_CFLAGS=-O2"]; `. That fixes compilation (only tested with 0.31.3, but presumably works for 0.31 as well).

Hmm, this:
```
nixpkgs.overlays = [
  (self: super: {
    notmuch = super.notmuch.overrideAttrs (oldAttrs: rec {
      makeFlags = [ "V=1" "TEST_CFLAGS=-O2"];
    });
  })];
```
doesn't seem to fix it on my end
