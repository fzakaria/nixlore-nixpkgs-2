From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libwebrtc
Date: Fri, 09 Oct 2020 14:32:56 +0000
Message-ID: <100062.c706217121@nixpkgs.nixlore.dev>
In-Reply-To: <100062@nixpkgs.nixlore.dev>
References: <100062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100062#issuecomment-706217121
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently there's a problem with gclient, as it tries to fetch the source

Yeah, that should be the most difficult problem to solve.

> Working on pre-fetching those deps and then placing them into the right dir in configure

That would be very nice if that works out.

If it turns out to be too difficult and if `gclient` fetches the dependencies in a deterministic way (AFAIK all dependencies are either specified via a Git revision (but git-clone isn't deterministic IIRC) or e.g. a hash of the binary to fetch) then you could also write an intermediate fixed-output derivation that takes the `libwebrtc` source and then runs `gclient` to fetch the sources.

**Edit:** Oh and huge thanks for looking into this btw :)
