From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: Fix overriding with overlay-style stdenv
Date: Tue, 11 Apr 2023 22:08:12 +0000
Message-ID: <225051.c1504187954@nixpkgs.nixlore.dev>
In-Reply-To: <225051@nixpkgs.nixlore.dev>
References: <225051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225051#issuecomment-1504187954
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that the dummy value of `buildFlags` and `buildFlagsArrary` should be `null` instead of `""`.

It doesn't cause problem in the original implementation because it is never passed as an argument to `stdenv.mkDerivation` -- it is the default value of the *function argument*, and it won't be inside `args'` in most cases since users will remove them upon seeing the warning. In this implementation, however, I need to choose a dummy value and pass it so that `finalAttrs.buildFlags` can be used to warn users when they intended to use them, no matter if it appears inside the initial attribute set or the `overrideAttrs` attribute set. Passing it as `null` prevents it from becoming a variable in the build commands.
