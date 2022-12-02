From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Path library design
Date: Fri, 02 Dec 2022 12:17:09 +0000
Message-ID: <200718.c1335153394@nixpkgs.nixlore.dev>
In-Reply-To: <200718@nixpkgs.nixlore.dev>
References: <200718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200718#issuecomment-1335153394
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the Nix language isn't suitable for implementing a path library, since it's not a general purpose language and the string processing required for path operations is going to be painfully slow. E.g. you don't want a lot of regex-splits and `concatStringsSep "/"` on the critical path.

It's probably better to add any needed operations (such as appending to a path in a way that returns a canonical representation) to the language.
