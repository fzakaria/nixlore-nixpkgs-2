From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cataclysm-dda: update locale path patch
Date: Mon, 15 Aug 2022 20:48:22 +0000
Message-ID: <186521.c1215776453@nixpkgs.nixlore.dev>
In-Reply-To: <186521@nixpkgs.nixlore.dev>
References: <186521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186521#issuecomment-1215776453
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are several issues with building the current CDDA master via the Nixpkgs cataclysm-dda-git derivation:

* Upstream makefile currently does not install locale files, at least on Linux. I [a PR](https://github.com/CleverRaven/Cataclysm-DDA/pull/60130) to fix this upstream.
* cataclysm-dda-git was [failing to build](https://hydra.nixos.org/job/nixpkgs/trunk/cataclysm-dda-git.x86_64-darwin) on x86_64-darwin some time ago, so it was marked as broken. I don't know if it builds with current Nixpkgs master.
* I don't know if upstream makefile currently installs CDDA properly on Darwin when built via Nixpkgs. There have been some changes.
* If all of the above are fixed, *and* the output tree on Darwin still looks the same, then we might need a patch like this:

    patch```patch
    diff --git a/src/translations.cpp b/src/translations.cpp
    index 875338921e..a70d19b6bb 100644
    --- a/src/translations.cpp
    +++ b/src/translations.cpp
    @@ -59,13 +59,11 @@ std::string locale_dir()
    {
     std::string loc_dir = PATH_INFO::langdir();
    #if defined(LOCALIZE)
    -#if !defined(__ANDROID__) && ((defined(__linux__) || defined(BSD) || (defined(MACOSX) && !defined(TILES))))
     if( !PATH_INFO::base_path().empty() ) {
         loc_dir = PATH_INFO::base_path() + "share/locale";
     } else {
         loc_dir = PATH_INFO::langdir();
     }
    -#endif
    #endif // LOCALIZE
     return loc_dir;
    }
    ```
