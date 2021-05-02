From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow swap size and partition UUIDs to be specified in make-disk-image
Date: Sun, 02 May 2021 21:20:19 +0000
Message-ID: <121532.c830873886@nixpkgs.nixlore.dev>
In-Reply-To: <121532@nixpkgs.nixlore.dev>
References: <121532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121532#issuecomment-830873886
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:exclamation:  :x: This is a soft "think about the consequences" type of thing. `make-disk-image` is, in my opinion, a terrible implementation of the desired results. And we probably shouldn't expand on it anymore. It already is doing too much, in brittle ways.

Furthermore, it's one of the (IIRC) four different implementations of disk image and filesystem image building in Nixpkgs. And I think it's probably the worst of the bunch.

I don't think adding *even more* complexity here is a good thing. This is a public interface, which is being used elsewhere, and the more we add to it, the more we need to continue maintaining.

Note that I **want** us to have a proper filesystem/disk image building tooling!! And I'm not alone! See #23052 for someone else thinking about the issue.

I might have to have a go at finishing up my proposal for the interface / implementation of what I believe to be the proper way to go. A sneak peek [can be seen here](https://github.com/NixOS/mobile-nixos/tree/master/lib/image-builder). The main thing missing is to have the option to make *either* the steps be their distinct derivations (current state) or create a "big builder script". The latter being required when building disk images on e.g. hydra, where distinct derivations are limited in size.

So uh... I really don't know what to make of this PR :/. The only reason I fixed-up the correctness issue with auto-sizing was because the feature had been merged.
