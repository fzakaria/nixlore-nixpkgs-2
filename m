From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.virtualbox: Port to python
Date: Sun, 16 Aug 2020 00:34:58 +0000
Message-ID: <94858.rc471048300@nixpkgs.nixlore.dev>
In-Reply-To: <94858.patch.5f5c990ea068@nixpkgs.nixlore.dev>
References: <94858@nixpkgs.nixlore.dev> <94858.patch.5f5c990ea068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94858#discussion_r471048300
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/virtualbox.nix b/nixos/tests/virtualbox.nix
> @@ -205,96 +205,105 @@ let
>      };
>  
>      testSubs = ''

This is pretty ugly and the reason why I used the `name` attribute back then was to work around lack of serialisation. With Python however, [`json`](https://docs.python.org/3/library/json.html) is part of the kitchen sink, so we can simply `toJSON` the attributes above.
