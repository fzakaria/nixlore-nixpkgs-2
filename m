From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Tue, 11 Jul 2023 17:52:08 +0000
Message-ID: <177272.c1631247241@nixpkgs.nixlore.dev>
In-Reply-To: <177272@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#issuecomment-1631247241
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is no `tryEval` variant which happens to catch any `throw` messages?

Unfortunately that is correct. It is an intentional design choice to keep the language deterministic without pinning down evaluation order, iiuc.
I've written two issues that may help work around this limitation, although I think you'll want something that works today. See https://github.com/NixOS/nix/issues/8689  and the other issues linked there.


Something that could be implemented using today's Nix, is an extra function on the module system types for the purpose of getting all the type errors that originate from that type for some value.
