From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_systemd:_remove_patchelf,_coreutils_from_native?= =?utf-8?q?BuildInputs_as_it_is_p=E2=80=A6?=
Date: Mon, 26 Jul 2021 18:25:56 +0000
Message-ID: <131482.c886928313@nixpkgs.nixlore.dev>
In-Reply-To: <131482@nixpkgs.nixlore.dev>
References: <131482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131482#issuecomment-886928313
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add some clarification:

This patch was initiated because specifying `patchelf` as a `nativeBuildInput` makes it impossible to use a `stdenv` which provides a custom patchelf.
- For example, patchelf is currently [broken](https://github.com/NixOS/patchelf/pull/269) for PowerPC ELFs and requires a patched patchelf (for now).
- My cross stdenv for PowerPC provides `patchelf-git` - by not overriding it globally this avoids a mass rebuild due to affecting the native stdenv as well.
- In this case, systemd's explicit dependency pulls in the wrong patchelf, which is used instead of the stdenv provided executable.
- I have no idea why it was listed in the first place.

The nixpkgs manual lists packages provided by stdenv: [6.2. Tools provided by stdenv](https://nixos.org/manual/nixpkgs/unstable/#sec-tools-of-stdenv) - `patchelf` and `coreutils` are part of stdenv.

No specific reasoning for removing `coreutuils` (consider it collateral) other than that it appears redundant as well if its presence is implied by stdenv.
