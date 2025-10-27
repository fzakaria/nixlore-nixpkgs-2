From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: cross compile support
Date: Mon, 27 Oct 2025 17:23:43 +0000
Message-ID: <222407.c3452481361@nixpkgs.nixlore.dev>
In-Reply-To: <222407@nixpkgs.nixlore.dev>
References: <222407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222407#issuecomment-3452481361
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works for the happy path of "default erlang and elixirs". But there are some references in here that break the package scoping as they go back to the top-level for build purposes. These need to match the expected, e.g. if you are going for OTP 27 you need OTP 27 everywhere, so have to be carefully handled even for the non-cross case which this will impact.

I have some staged changes that will fix this for erlang versions, and some other cleanups that I learned along with the cross stuff. Unfortunately I haven't figured out how to handle elixir versions yet. e.g. if you extend beamPackages with a different default elixir it won't be represented by the build dependencies, meaning you could build with an unexpected version of elixir.

Some of this investigation reinforced my desire to create an elixirPackages under beamPackages. So you'd select `beam28Packages.elixir119Packages.hex`. Unfortunately this is a moderately sized change as a new package scope would need to be added. I'm definitely interested in feedback on this idea.

I'll try and find some more time this week to look at elixir again in the current structure. I think these changes can end up being non-breaking, so we should be able to get them merged at any time.
