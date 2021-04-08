From: "drodriguez" <drodriguez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Fix Darwin SDK module
Date: Thu, 08 Apr 2021 17:09:41 +0000
Message-ID: <118781.c815992828@nixpkgs.nixlore.dev>
In-Reply-To: <118781@nixpkgs.nixlore.dev>
References: <118781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118781#issuecomment-815992828
X-GitHub-Login: drodriguez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it not work to just add `dontFixCmake = true;` for the relevant derivation?

I am not trying to build other derivation. I am trying to use CMake to build an external project (not a Nix package). Imagine a library targeted to iOS: CMake supports using the Darwin SDKs to compile for those targets, but the replacement done by the Nix packaging breaks that support. `dontFixCmake` is something that works inside Nix, but I cannot apply it outside, it only applies when doing `cmakeConfigurePhase`, which is what other packages do.

I will add that comment shortly. I was thinking in adding it, but it finished building successfully last night and I wasn't thinking clearly.
