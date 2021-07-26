From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_systemd:_remove_patchelf,_coreutils_from_native?= =?utf-8?q?BuildInputs_as_it_is_p=E2=80=A6?=
Date: Mon, 26 Jul 2021 13:09:18 +0000
Message-ID: <131482.rc676587649@nixpkgs.nixlore.dev>
In-Reply-To: <131482.patch.b6ac1dedf50a@nixpkgs.nixlore.dev>
References: <131482@nixpkgs.nixlore.dev> <131482.patch.b6ac1dedf50a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131482#discussion_r676587649
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -271,9 +270,7 @@ stdenv.mkDerivation rec {
>      gperf
>      ninja
>      meson
> -    coreutils # meson calls date, stat etc.

Was initially introduced in https://github.com/NixOS/nixpkgs/commit/3240b48f7468990457b6975c79f0e3e26316bbae#diff-a284772b505bd573f834b58591d380128545257d9e02601dbe112548526c8710R79-R82 and is still required in general. The usage here was added by myself in https://github.com/NixOS/nixpkgs/commit/eb862c48ddc288243c5447e8decc623b10ef165c#diff-a284772b505bd573f834b58591d380128545257d9e02601dbe112548526c8710R34 as apparently it wasn't part of stdenv back then? Can you please provide details why we don't need it anymore? IMHO this is part of the work of proposing such a change. Give me a explanation not just a description of the action taken. If it still compiles it is even more curious to figure out why it was needed initially.
