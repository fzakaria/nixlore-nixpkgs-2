From: "nglen" <nglen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Sat, 12 Sep 2020 18:19:32 +0000
Message-ID: <93725.c691526702@nixpkgs.nixlore.dev>
In-Reply-To: <93725@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#issuecomment-691526702
X-GitHub-Login: nglen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests were failing because they still checked the old location for the pulse/jack directories. The commit I just sent fixes this.

The `spa_pod_get_fraction` part confused me but it turns out that isn't a failing test but a debug message within a function which is expected to fail. Notice the assert [here](https://gitlab.freedesktop.org/pipewire/pipewire/-/blob/master/spa/tests/test-pod.c#L334) for a negative error code. Even more confusingly, the long object prints are completely unrelated debug information from somewhere else.
