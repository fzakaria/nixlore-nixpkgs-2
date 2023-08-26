From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qgis: 3.28.3 -> 3.32.2
Date: Sat, 26 Aug 2023 10:57:07 +0000
Message-ID: <250717.c1694259023@nixpkgs.nixlore.dev>
In-Reply-To: <250717@nixpkgs.nixlore.dev>
References: <250717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250717#issuecomment-1694259023
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for testing @timlinux.

> 1. I think building the tests is pretty wasteful of natural resources (electricity etc) since most likely no user will use them and we don't actually run them to verify our build is good (I don't think that is needed).

Yes, if tests are not executed a part of build process, we can try to enable them them or disable them completely using 
```
"-DENABLE_TESTS=False"
```
> 2. QGIS Server - again I think we should probably disable this and make separate package for it

Yes, I agree with this. Would you please create issue for that ?

> 3. Application shortcuts - in my tweaked version I made symlinks in the post build step to link qgis -> qgis-latest and qgis -> qgis-ltr so that if you install both packages you can launch them without having to figure out their absolute path in the store. Similarly it would be nice to generate discrete .desktop files for each build profile so they can be launched easily from the users WM.
>    ![image](https://user-images.githubusercontent.com/178003/263241393-d47c316c-d1c5-42c5-af28-d801a1c147af.png)

Yes, I think we can do this. Would you please create issue for that ?

> 4. I tested with SAGA and that seems to work nicely (using the newish SAGA python plugin). Could you clarify what is needed to have a build with GRASS support - and also perhaps consider enabling GRASS by default?

GRASS support should be enabled by default using `withGrass` parameter which is `true` by default.

> Thanks so much for completing my NixOS experience with this patch!

You are welcome. And as I already said, you are welcome to be a part of Nix Geospatial team.
