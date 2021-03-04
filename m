From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud21: init at 21.0.0, set as default version
Date: Thu, 04 Mar 2021 07:57:40 +0000
Message-ID: <113958.c790407258@nixpkgs.nixlore.dev>
In-Reply-To: <113958@nixpkgs.nixlore.dev>
References: <113958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113958#issuecomment-790407258
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @eyJhb which rev were you on and what did you do to fix it? Asking because there might be a change on master that isn't tested against this branch and when merging this, Nextcloud would start to fail.

Sorry! So the rev I am running it on is `d12574353329291e661805312544b1c68c13911e` and then I pick out this build by doing so

```
{ config, pkgs, ... }:

let
  ma27pkgs = import /home/eyjhb/projects/nixos/nixpkgs {};
in {
  services.nextcloud = {
    package = ma27pkgs.nextcloud21;
   ....
  };
```

I am not sure  if this is a incorrect way of doing it. I just think it "should work" (TM).

But instead I get this page 

```
Internal Server Error

The server encountered an internal error and was unable to complete your request.
Please contact the server administrator if this error reappears multiple times, please include the technical details below in your report.
More details can be found in the server log.
```

I don't really get much in my logs, and I am not entirely sure where they should be located either way (I only have the above warning, but that seems to always be there).

> Also, do you still have the problem you described in IRC today? If so, how can I reproduce it?

Sorry, I completely oversaw this. The issue was actually Deck not supporting this. Opening notes instead, I could see it update in real time.
So I was mislead to believe that Deck should do so as well, but confirmed that it is not the case.
