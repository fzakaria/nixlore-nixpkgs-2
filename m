From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] [staging] fetchFromGitHub: name source with content intristic to the value
Date: Fri, 07 Jan 2022 20:45:27 +0000
Message-ID: <153386.c1007729116@nixpkgs.nixlore.dev>
In-Reply-To: <153386@nixpkgs.nixlore.dev>
References: <153386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153386#issuecomment-1007729116
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really have time ATM to write a properly long comment, but I propose we *don't* do this now, with 8-12 months to do something better and if that doesn't happen then we return to this and I, tail between my legs, apologize for the delay.

The extremely concise description of what I want to do is:

1. Use floating CA derivation for fetching
2. Fetch outputs and commit message (but not full commit history!)
2. Use "merkle inclusion proofs" to demonstrate that the commit message corresponds to the data. This is a fancy way of saying:
   - We have data with this tree hash
   - That tree hash is in this black box which is the commit message (we don't even need to parse it, though we may want to)
   - The derivation suceeds only of the proof checks out

What this means is we can simple *stop bothering with NAR hashes* and yet not doom ourselves to more pointless rebuilds. Simpler UX with no gotchas. Best of both worlds!

How does that sound, @jonringer?
