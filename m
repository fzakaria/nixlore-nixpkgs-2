From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity-gtk3: re-introduce at 3.0.2
Date: Wed, 05 May 2021 14:32:22 +0000
Message-ID: <121788.c832737348@nixpkgs.nixlore.dev>
In-Reply-To: <121788@nixpkgs.nixlore.dev>
References: <121788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121788#issuecomment-832737348
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sqlite` can also be de-vendored with ease and it doesn't look like the JACK we pass in is getting picked up by the vendored portaudio.

```
-- ========== Configuring portaudio ==========
-- Using 'portaudio' local library
-- Found ALSA: /nix/store/2cn2jq3lzas1w5c2n4s1pj5xrzgp97dx-alsa-lib-1.2.4/lib/libasound.so (found version "1.2.4") 
CMake Warning at cmake-proxies/portaudio-v19/CMakeLists.txt:91 (find_package):
  By not providing "Findjack.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "jack", but
  CMake did not find one.

  Could not find a package configuration file provided by "jack" with any of
  the following names:

    jackConfig.cmake
    jack-config.cmake

  Add the installation prefix of "jack" to CMAKE_PREFIX_PATH or set
  "jack_DIR" to a directory containing one of the above files.  If "jack"
  provides a separate development package or SDK, be sure it has been
  installed.
```
