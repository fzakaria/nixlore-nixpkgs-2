From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init: chromium darwin
Date: Wed, 19 Jul 2023 07:57:03 +0000
Message-ID: <244152.c1641604013@nixpkgs.nixlore.dev>
In-Reply-To: <244152@nixpkgs.nixlore.dev>
References: <244152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244152#issuecomment-1641604013
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @amjoseph-nixpkgs there doesn't seem to be an existing chromium-bin.

Right; I was suggesting that you create one.  But, as you point out:

> There wouldn't be a need for `if stdenv.hostPlatform.isDarwin then chromium-bin else ...` in `all-packages.nix`, correct?

I guess if you really want to avoid creating another top-level entry you could just have `callPackage ../applications/networking/browsers/chromium/darwin.nix {}`.

The `-bin` convention is pretty well-established, though.  We have 163 packages in `all-packages.nix` with the `-bin` suffix (including `firefox`).
