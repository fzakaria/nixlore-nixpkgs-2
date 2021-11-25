From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tensorflow: 2.4.2 -> 2.7.0
Date: Thu, 25 Nov 2021 20:17:33 +0000
Message-ID: <147081.c979452731@nixpkgs.nixlore.dev>
In-Reply-To: <147081@nixpkgs.nixlore.dev>
References: <147081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147081#issuecomment-979452731
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if it's in-scope for this particular change, but my colleague @iwanders and I have been experiencing some significant frustrations with the existing Tensorflow 2.4.2 from nixpkgs around version mismatches with protobuf and gRPC. Specifically, it seems like the existing `TF_SYSTEM_LIBS` wants to use gRPC from nixpkgs (which then propagates protobuf 3.18 from nixpkgs), whereas Tensorflow's vendored protobuf is 3.9, significantly older.

Given that the notes in that file about issues with `com_google_protobuf` are from a commit that's almost a year old, possibly there's a chance to reevaluate and try to bring some coherence to this story?

As another example, googleapis is [now packaged for Nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/googleapis-common-protos/default.nix), I believe, so it should also be possible to also avoid using the vendored copy of that one as well.
