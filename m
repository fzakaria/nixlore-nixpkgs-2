From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple_sdks: init with 11.1, 11.3, 12.1, 12.3, 13.1, and 13.3
Date: Sat, 06 May 2023 00:23:27 +0000
Message-ID: <229210.c1536934707@nixpkgs.nixlore.dev>
In-Reply-To: <229210@nixpkgs.nixlore.dev>
References: <229210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229210#issuecomment-1536934707
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should `releases.nix` be in the SDK or up a level? 

It should, but I'm hesitant to refactor *all* of the SDKs at the moment, so I'm trying to keep changes localized to the SDK for 13.

> I like the idea of making the SDK more generic, so new versions can be added more easily, but how would this work with other SDKs? Did you have to do a lot of manual manipulate of the files from the generated ones?

Thankfully, all of the 11.0+ releases seem to follow a similar pattern. I imagine each will have its own nix expression for public and private frameworks, as well as fixups, but that they'll have a lot in common. 

If we wanted to move away from checking in the auto-generated public dependencies, we could instead make use of `lib.optionals` to conditionally add different frameworks depending on the SDK version.

I just updated the PR description with a bit of documentation for what the `frameworks` dir is for currently. Let me know if that's at all coherent!
