From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: 0.4.4.5 -> 0.4.4.6
Date: Fri, 20 Nov 2020 01:18:36 +0000
Message-ID: <104076.c730767623@nixpkgs.nixlore.dev>
In-Reply-To: <104076@nixpkgs.nixlore.dev>
References: <104076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104076#issuecomment-730767623
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the security label. Fixes TROVE-2020-005. (https://trac.torproject.org/projects/tor/wiki/TROVE)

```
  o Major bugfixes (security, backport from 0.4.5.1-alpha):
    - When completing a channel, relays now check more thoroughly to
      make sure that it matches any pending circuits before attaching
      those circuits. Previously, address correctness and Ed25519
      identities were not checked in this case, but only when extending
      circuits on an existing channel. Fixes bug 40080; bugfix on
      0.2.7.2-alpha. Resolves TROVE-2020-005.
```

Daemon starts up, bootstraps the connection as soon as I try to use the proxy socket, LGTM.
