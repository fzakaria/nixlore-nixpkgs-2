From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.copySystemConfiguration + flake = ThrownError
Date: Sun, 06 Sep 2020 16:52:04 +0000
Message-ID: <97252.c687840000@nixpkgs.nixlore.dev>
In-Reply-To: <97252@nixpkgs.nixlore.dev>
References: <97252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97252#issuecomment-687840000
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error happens in the top-level activation script -- how would it know which flake to use? It isn't connected to `nixos-rebuild` in any way except that it is passed to a `nix build` invocation. You'd have to get `~/myFlakeDir` all the way into the activation script, and I don't think there's any sane way to do so. This would require special logic in a multitude of places.

Instead, what's your use case for this option? Maybe we could brainstorm a workaround that would suffice.
