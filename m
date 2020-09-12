From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Sat, 12 Sep 2020 14:24:36 +0000
Message-ID: <93725.c691497299@nixpkgs.nixlore.dev>
In-Reply-To: <93725@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#issuecomment-691497299
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the failing tests, the x86_64 looks weird, says all tests passed but still considers the build failed. There is also this line in the log: `'spa_pod_is_fraction(pod)' failed at ../spa/include/spa/pod/iter.h:315 spa_pod_get_fraction()`

The aarch64 tests on the other hand complain about not finding pulse and jack dirs, so maybe that is worth a look?  Or if pulse and jack are not supported on aarch64 to begin with, they should always be disabled there along with their tests.
