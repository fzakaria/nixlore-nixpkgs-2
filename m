From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixUnstable: 2.4pre20201102_550e11f -> 2.4pre20201105_387f824
Date: Sat, 07 Nov 2020 13:36:10 +0000
Message-ID: <102932.r525653511@nixpkgs.nixlore.dev>
In-Reply-To: <102932@nixpkgs.nixlore.dev>
References: <102932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102932#pullrequestreview-525653511
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the change itself seems fine, I'd like to mention that Hydra doesn't build stuff anymore in `hydra-queue-runner` which can be reproduced by running `nixos/tests/hydra` on `master` and on this branch.

Unfortunately I don't have the time right now to look at this, but since Hydra requires `nixUnstable` these days, this is something that should be taken care of (cc @edolstra).

After a brief check I identified https://github.com/NixOS/nix/commit/c4d903ddb009aa6472530699e154d85a24eac51d and https://github.com/NixOS/nix/commit/b43c13a9161daf1801188e61104debafa5243fe1 to be the cause, however I acknowledge that those are relevant fixes and I don't know enough about that to patch Hydra accordingly.
