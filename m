From: "emptyflask" <emptyflask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ruby_3_0: init 3.0.0
Date: Fri, 12 Feb 2021 01:34:25 +0000
Message-ID: <107933.c777909684@nixpkgs.nixlore.dev>
In-Reply-To: <107933@nixpkgs.nixlore.dev>
References: <107933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107933#issuecomment-777909684
X-GitHub-Login: emptyflask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't used `nixpkgs-update` either, but I've attempted `nixpkgs-review` on its own inside my nixpkgs repo.
```
nix-shell -p nixpkgs-review --run "nixpkgs-review pr 107933"
```

Running it takes a *very* long time (and is checking for each package on every cachix source on my system!), so I re-ran with `nixpkgs-review pr -p ruby_3_0 107933`, and it hangs on: 

```
[1/12/14 built, 1 copied (1.3/1.3 MiB), 1.3 MiB DL] building ruby-3.0.0 (installPhase): retrying SocketError (Failed to open TCP connection to rubygems.org:443 (getaddrinfo: Name or service not known)) after 25 seconds...
```
I'll retry after applying @manveru's patch.
