From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove `nixpkgs.config.pulseaudio`; build packages with Pulse support by default
Date: Fri, 24 Sep 2021 18:57:55 +0000
Message-ID: <139344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139344
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I don't have a bunch of time to write this all out elegantly but I wanted to start the discussion somewhere more permanent than Matrix.

`nixpkgs.config.pulseaudio` recently caused some `nixos-unstable`-branch users headaches.

I filed this issue: https://github.com/NixOS/nixpkgs/issues/138332 which was solved by this PR: https://github.com/NixOS/nixpkgs/pull/138345

The gist is:

* This PR https://github.com/NixOS/nixpkgs/pull/136735 added `libopenmpt` as a dependency to gtk-webkit, and made it so that it would be built with `usePulseAudio ? config.pulseaudio or false`.
* Most other GUI packages are built with a conditional that tends to default evaluate to true
* Some users have `config.pulseaudio = true`
* All of these users were accustomed to getting cache hits (meaning gtk-webkit deps just happened to all be hitting cases where they were landing in the "true" case for building with pulse support).
* All of the sudden many of us were experiencing **massive** rebuilds on every channel advancement

Fortunately someone identified the issue, prompting discussion. Now that we've patched over the issue, removing the massive rebuilds, its time to discuss removing this anti-feature.

1. It splits the cache. It just happens that, with this last incident patched, we happen to hit the "split" that accommodates most of our desktop users.

2. My understanding is that `nixpkgs.config` was meant to configure attributes of the nixpkgs set, rather than basically acting as global MAKEFLAGS. 

3. Users that *really need to avoid PulseAudio* are already free to do so by overriding these packages with `withPulseAudio = false`.

4. It just feels like it's time to build things with Pulse support by default, especially since this flag starts to stick out even more like a sore thumb as some applications consider/adopt PipeWire.


I'm not necessarily volunteering to implement this, I'm not sure how large of an undertaking it would be, but I wanted this to be tracked.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139344
