From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jack-example-tools: add darwin support
Date: Fri, 08 Sep 2023 16:14:20 +0000
Message-ID: <254039.r1617822575@nixpkgs.nixlore.dev>
In-Reply-To: <254039@nixpkgs.nixlore.dev>
References: <254039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254039#pullrequestreview-1617822575
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 254039` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- jack-example-tools

I don't really use JACK on Darwin, but using the dummy driver shows that the example tools can connect to a running JACK server.
```
[nix-shell:~/.cache/nixpkgs-review/pr-254039]$ /nix/store/9fzmz01s17jvfcs31c16xj05286d0011-jack2-1.9.22/bin/jackd -d dummy &
[1] 2127

[nix-shell:~/.cache/nixpkgs-review/pr-254039]$ jackdmp 1.9.22
Copyright 2001-2005 Paul Davis and others.
Copyright 2004-2016 Grame.
Copyright 2016-2023 Filipe Coelho.
jackdmp comes with ABSOLUTELY NO WARRANTY
This is free software, and you are welcome to redistribute it
under certain conditions; see the file COPYING for details
JACK server starting in realtime mode with priority 10
self-connect-mode is "Don't restrict self connect requests"


[nix-shell:~/.cache/nixpkgs-review/pr-254039]$ jack_evmon &
[2] 2128

[nix-shell:~/.cache/nixpkgs-review/pr-254039]$ Graph reordered
Graph reordered


[nix-shell:~/.cache/nixpkgs-review/pr-254039]$ jack_metro --bpm 120
Client metro registered
Port 5 registered
Graph reordered
Graph reordered

^CPort 5 unregistered
Graph reordered
Client metro unregistered
Graph reordered
signal received, exiting ...
```
I *think* this is okay.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
