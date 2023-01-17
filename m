From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stuntrally: 2.6.2 -> 2.7
Date: Tue, 17 Jan 2023 17:08:05 +0000
Message-ID: <211152.c1385749636@nixpkgs.nixlore.dev>
In-Reply-To: <211152@nixpkgs.nixlore.dev>
References: <211152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211152#issuecomment-1385749636
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~[Latest CI build](https://github.com/stuntrally/stuntrally/actions/runs/3448019539/jobs/5754638348) for 2.7 passed on Ubuntu 20.04.5 with OGRE 13.4.4 from Conan. I'll try rolling back to ogre 13.4.4, see if that changes anything.~~

Scratch that, I found a relevant issue: https://github.com/stuntrally/stuntrally/issues/90
I'll try adding the cmake flags from [the SR wiki](https://stuntrally.tuxfamily.org/wiki/doku.php?id=compile) to the ogre build...

Looks like that helped, but still isn't enough. Compilation succeeded, but linking now fails with errors like:
```
/nix/store/178vvank67pg2ckr5ic5gmdkm3ri72f3-binutils-2.39/bin/ld: /nix/store/j0sywibhcfz13zz80v0mbyv5ga1m56vw-mygui-3.4.0/lib/libMyGUI.OgrePlatform.a(MyGUI_OgreDataManager.cpp.o): in function `MyGUI::OgreDataManager::getData(std::__cxx>
(.text+0x1989): undefined reference to `Ogre::ResourceGroupManager::openResource(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allo>
/nix/store/178vvank67pg2ckr5ic5gmdkm3ri72f3-binutils-2.39/bin/ld: (.text+0x1a3a): undefined reference to `Ogre::NedPoolingImpl::deallocBytes(void*)'
```
MyGUI was still compiling against OGRE 1.9, let's see if that fixes it.
