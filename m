From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mix2nix: init at 0.1.2
Date: Tue, 04 May 2021 02:46:20 +0000
Message-ID: <121555.c831652948@nixpkgs.nixlore.dev>
In-Reply-To: <121555@nixpkgs.nixlore.dev>
References: <121555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121555#issuecomment-831652948
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First review. This might take a bit of time, but feel free to ask me for help with anything. I want to try to make this as easy as possible for you!

First positive thing, it builds without a problem! :-)

I do think there will be a problem with usage though. I've removed buildMix in that PR https://github.com/NixOS/nixpkgs/pull/112477/files
Feel free to bring it back. (I've also removed the escript bootstrap, you can bring it back as will if you thing it's needed).
It might be a good occasion to remove some of the dust from that file (I feel there are a lot of legacy stuff, but I could be wrong).

I've tested the generations of the deps.nix, it works as expected! (just like you mentioned in the readme, we can figure out the git deps later.). One thing that would be good though is to show how it might be used to build a project.
Currently the beam readme reference a mixDeps variable that is just a directory including all of the files of the dependencies. Since this generates a deps.nix that is an attribute set, maybe we can include an example of how to use it with a phoenix project? You mentioned in the readme that it was working for you. Perhaps you can share the way you use it?
If you need help updating the docs, just let me know and I can suggest something.

I'm adding here for reference other efforts at doing this
https://gitlab.com/manveru/mixnix/-/tree/master
https://github.com/transumption/mix-to-nix
