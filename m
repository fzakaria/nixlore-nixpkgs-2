From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiv2: 0.27.2 -> 0.27.3
Date: Sun, 30 Aug 2020 05:28:56 +0000
Message-ID: <96648.r478173027@nixpkgs.nixlore.dev>
In-Reply-To: <96648@nixpkgs.nixlore.dev>
References: <96648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96648#pullrequestreview-478173027
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Changes look mostly okay:

    - https://github.com/Exiv2/exiv2/releases/tag/v0.27.3
    - https://github.com/Exiv2/exiv2/issues/1018#issuecomment-604539346

2. It might be possible to remove these two lines:

    https://github.com/NixOS/nixpkgs/blob/250735e07efcf240c083928af3b227bffccf8de3/pkgs/development/libraries/exiv2/default.nix#L80
    https://github.com/NixOS/nixpkgs/blob/250735e07efcf240c083928af3b227bffccf8de3/pkgs/development/libraries/exiv2/default.nix#L89

    since https://github.com/Exiv2/exiv2/pull/1213 should do that.

3. Python tests have been run by default [for a while now](https://github.com/Exiv2/exiv2/blob/v0.27.3/CMakeLists.txt#L105), we can remove:

    https://github.com/NixOS/nixpkgs/blob/250735e07efcf240c083928af3b227bffccf8de3/pkgs/development/libraries/exiv2/default.nix#L97-L99

4. :red_circle: There is a regression in aarch64-linux builds compared to previous update:

    https://github.com/NixOS/nixpkgs/pull/67453/checks?check_run_id=203082000

    Upstream issue: https://github.com/Exiv2/exiv2/issues/1244
    Upstream pull request fixing that (likely not backportable): https://github.com/Exiv2/exiv2/pull/1252

    **Edit:** This workaround might work https://github.com/Exiv2/exiv2/commit/1ea63ccb345a4498b41cb8842622ba7ecc9fd484.patch

5. Could you add a comment that 

    https://github.com/NixOS/nixpkgs/blob/250735e07efcf240c083928af3b227bffccf8de3/pkgs/development/libraries/exiv2/default.nix#L111-L117

    (introduced in https://github.com/NixOS/nixpkgs/commit/f1a58aba151e59c4a5c438c501663944d608011f)

    and

    https://github.com/NixOS/nixpkgs/blob/250735e07efcf240c083928af3b227bffccf8de3/pkgs/development/libraries/exiv2/default.nix#L40-L44

    (introduced in https://github.com/NixOS/nixpkgs/pull/81091)

    can be removed once https://github.com/Exiv2/exiv2/pull/1263 is merged?
