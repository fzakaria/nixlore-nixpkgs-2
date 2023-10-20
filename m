From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.lomiri-ui-extras: init at 0.6.2
Date: Fri, 20 Oct 2023 23:36:33 +0000
Message-ID: <247101.c1773523504@nixpkgs.nixlore.dev>
In-Reply-To: <247101@nixpkgs.nixlore.dev>
References: <247101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247101#issuecomment-1773523504
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the exiv2 bump in #231244 breaks this on master:

```
[  1%] Building CXX object modules/Lomiri/Components/Extras/plugin/CMakeFiles/lomiri-ui-extras-plugin.dir/lomiri-ui-extras-plugin_autogen/mocs_compilation.cpp.o
In file included from /build/source/build/modules/Lomiri/Components/Extras/plugin/lomiri-ui-extras-plugin_autogen/OHEM2FCV2D/moc_photo-metadata.cpp:10,
                 from /build/source/build/modules/Lomiri/Components/Extras/plugin/lomiri-ui-extras-plugin_autogen/mocs_compilation.cpp:7:
/build/source/build/modules/Lomiri/Components/Extras/plugin/lomiri-ui-extras-plugin_autogen/OHEM2FCV2D/../../../../../../../../modules/Lomiri/Components/Extras/plugin/photoeditor/photo-metadata.h:62:19: error: 'AutoPtr' in 'class Exiv2::Image' does not name a type
   62 |     Exiv2::Image::AutoPtr m_image;
      |                   ^~~~~~~
make[2]: *** [modules/Lomiri/Components/Extras/plugin/CMakeFiles/lomiri-ui-extras-plugin.dir/build.make:76: modules/Lomiri/Components/Extras/plugin/CMakeFiles/lomiri-ui-extras-plugin.dir/lomiri-ui-extras-plugin_autogen/mocs_compilation.cpp.o] Error 1
```
