From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stuntrally: 2.6.2 -> 2.7
Date: Mon, 16 Jan 2023 21:56:36 +0000
Message-ID: <211152.c1384605980@nixpkgs.nixlore.dev>
In-Reply-To: <211152@nixpkgs.nixlore.dev>
References: <211152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211152#issuecomment-1384605980
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails to build with (excerpt):

```
/build/source/source/ogre/CarReflection.cpp:96:31: error: 'class Ogre::Camera' has no member named 'setPosition'; did you mean 'getRealPosition'?
   96 |                         mCam->setPosition(Vector3::ZERO);
      |                               ^~~~~~~~~~~
      |                               getRealPosition
```

The [offending line in upstream has not been changed in 11 years](https://github.com/stuntrally/stuntrally/blame/2.7/source/ogre/CarReflection.cpp#L96). [The latest (13.5) OGRE doc](https://ogrecave.github.io/ogre/api/latest/class_ogre_1_1_camera.html#abb5bad7918a07b1e7408f183b177d1a0) says `Ogre::Camera::setPosition()` is deprecated now, but it seems to still be there... 

I'm building with OGRE 13 because [the StuntRally 2.7 documentation](https://stuntrally.tuxfamily.org/wiki/doku.php?id=compile) says it's what it's been tested with.

I'll keep investigating tomorrow
