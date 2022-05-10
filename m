From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: fix usage of gappsWrapperArgs with binary wrapper
Date: Tue, 10 May 2022 10:05:29 +0000
Message-ID: <172315.c1122188093@nixpkgs.nixlore.dev>
In-Reply-To: <172315@nixpkgs.nixlore.dev>
References: <172315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172315#issuecomment-1122188093
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You meant `postFixup`, not `postFixupPhase`.

Also this PR is based on a commit without https://github.com/NixOS/nixpkgs/pull/164163, which is why shell wrappers are winning. Try `nixos-unstable-small` (or `nixos-unstable`, which apparently just updated).

An actual fix would be to replace `wrapGAppsHook` with `(wrapGAppsHook.override { makeBinaryWrapper = makeWrapper; })`. That does create a single non-binary wrapper, which is fine. EDIT: or to have `makeWrapper` *after* `wrapGAppsHook` in `nativeBuildInputs`, apparently.
