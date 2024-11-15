From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init: lib.{collect',flattenAttrs}
Date: Fri, 15 Nov 2024 13:55:47 +0000
Message-ID: <221608.c2478896706@nixpkgs.nixlore.dev>
In-Reply-To: <221608@nixpkgs.nixlore.dev>
References: <221608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221608#issuecomment-2478896706
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `collect'` is not a depth first function. As soon as the value is collected it stops the recursion.

A depth first algorithm can stop its traversal at any depth it deems sufficient. I don't think it implies that the whole tree or graph is always traversed in its entirety.
Depth first / breadth first would be a completely internal property if it wasn't for things like errors and side effects like `builtins.trace`, but I'm not sure that we need users to care about that. (iiuc you could make it breadth first by putting a `(seq attrValues attrs [ (f path value) ])` instead of just `[ (f path value) ]`, but I'm probably mistaken and it doesn't matter. We might even need more detailed terminology to describe such variations of the implementation)
