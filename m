From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/undervolt: misc cleanups / fixes
Date: Sat, 27 Jun 2020 11:49:47 +0000
Message-ID: <90144.c650550025@nixpkgs.nixlore.dev>
In-Reply-To: <90144@nixpkgs.nixlore.dev>
References: <90144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90144#issuecomment-650550025
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR brings two major issues unfortunately:

* The option type change breaks configs as you can no longer use strings. This should at least be documented in the release notes.
* The newly introduced power limit option in [0.3.0](https://github.com/NixOS/nixpkgs/pull/91665) has an attribute which allows floats. The Nixopt for it would have to be a string which would be inconsistent with the rest. 

IMO we should keep the options as strings. They're command line flags passed as strings anyways, not numbers we do calculations with.
