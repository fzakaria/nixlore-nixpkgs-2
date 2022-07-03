From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: 2.1 -> 3.6.2.548020600 on darwin
Date: Sun, 03 Jul 2022 14:31:49 +0000
Message-ID: <179977.rc912495797@nixpkgs.nixlore.dev>
In-Reply-To: <179977.rc912488907@nixpkgs.nixlore.dev>
References: <179977@nixpkgs.nixlore.dev> <179977.rc912488907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179977#discussion_r912495797
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musescore/darwin.nix b/pkgs/applications/audio/musescore/darwin.nix
> @@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "Music notation and composition software";
>      homepage = "https://musescore.org/";
> -    license = licenses.gpl2;
> +    license = licenses.gpl3;

Fixed, it should be `gpl3Only`. Excerpt from source code of MuseScore:
```
/*
 * SPDX-License-Identifier: GPL-3.0-only
 * MuseScore-CLA-applies
 *
 * MuseScore
 * Music Composition & Notation
 *
 * Copyright (C) 2021 MuseScore BVBA and others
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License version 3 as
 * published by the Free Software Foundation.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see <https://www.gnu.org/licenses/>.
 */
```
