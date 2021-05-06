From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland{.bin,-scanner}: Add a pkg-config file for cross-compilation
Date: Thu, 06 May 2021 08:49:14 +0000
Message-ID: <121726.c833352217@nixpkgs.nixlore.dev>
In-Reply-To: <121726@nixpkgs.nixlore.dev>
References: <121726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121726#issuecomment-833352217
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I'm understanding correctly, when we just used the full Wayland package as a nativeBuildInput, we wouldn't have had this problem, right?

Yes and currently it's still possible to use the `wayland` package.

> Wouldn't it be simpler to just go back to using wayland?

If simplicity is the goal then sure (but then it wouldn't make sense to use multiple outputs in general).

> I'm wondering if it's really worth it to have a seperate wayland-scanner scanner output that just gets the bin output.

That's the important questions. Unfortunately there wasn't much (/any) feedback in #118406.
For some people it was confusing to have `wayland` in both `nativeBuildInputs` and `buildInputs`. The `$bin` output is also often used in general (but without a pkg-config file), `wayland-scanner` could be added to the list for [build-tools-in-build-inputs.md](https://github.com/jtojnar/nixpkgs-hammering/blob/97a0b25f86cff114692fd68d767cd1f38fc7ed6e/explanations/build-tools-in-build-inputs.md), could be used to reduce closure sizes a bit, and we have other hacky uses of multiple outputs (e.g. [Mesa](https://github.com/NixOS/nixpkgs/blob/77b82f3535a627a11972035e2c22154a8068d14b/pkgs/development/libraries/mesa/default.nix#L90)).

Anyway, that's in important question but would require some discussion.
