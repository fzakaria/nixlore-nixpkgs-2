From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Tue, 27 Apr 2021 15:57:11 +0000
Message-ID: <117881.c827720453@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#issuecomment-827720453
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firstly, apologies for my silence over the last week or so. I have been busy with work and also I am wavering a bit in terms of confidence that I can get this PR “ashore” given what we have seen for aarch64 and macOS which I lack access to hardware and software to in order to debug. As such, I have dropped the v1.0.x re-write and v1.6.x from the PR, leaving it with mainly few cleanup and polish efforts. Not much to be proud of, but still improvements. If these patches look okay to you, I am happy for them to be merged.

Do not fear though, I have not deleted the v1.0.x and v1.6.x expressions, but retained them in a different branch [1].

[1]: https://git.sr.ht/~ninjin/nixpkgs/log/julia-clean_abandoned

Taking a step back considering Julia/Nixpkgs, I have started to lean towards patching the official binary releases as a viable alternative after successfully patching the standard library source and rebuilding it using a binary release. If we lack the manpower and know-how (at least for now) to support the whole spectrum of architectures and operating systems when building from source (Julia is complex after all), this could be a feasible option for which there is precedence in Nixpkgs (thank goodness for pragmatism!) that allows us to “lean on” the upstream Julia Project while still bringing good software to our users. Maybe I am too idealistic, but I do feel uncomfortable putting my name on something that I am not very certain “works” and does not break anything for our end-users. You can find my current work in progress (without the standard library patching as it at the moment does not add any functionality, instead just doubling the build time) in a branch [2] where they are now functionally equivalent to my source-based v1.0.x and v1.6.x expressions. If this is not anathema, I would be happy clean up these expressions and put them in a separate PR. I am also confident that I could then move to patch Pkg.jl so that we can get a great majority of the Julia package ecosystem running smoothly for Nix/NixOS. Thoughts?

[2]: https://git.sr.ht/~ninjin/nixpkgs/log/julia-bin
