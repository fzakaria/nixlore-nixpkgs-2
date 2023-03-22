From: "LorenzoBettini" <LorenzoBettini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amarok: no sound when trying to play files
Date: Wed, 22 Mar 2023 15:51:58 +0000
Message-ID: <103543.c1479826510@nixpkgs.nixlore.dev>
In-Reply-To: <103543@nixpkgs.nixlore.dev>
References: <103543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103543#issuecomment-1479826510
X-GitHub-Login: LorenzoBettini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing the same problem:

```
WARNING: bool Phonon::FactoryPrivate::createBackend() phonon backend plugin could not be loaded
```

I've installed amarok with nix in KDE Neon (I hope these issues are also for Nix packages on other OSes), with

```
nix-env -iA nixpkgs.amarok
```

First of all, I need to start amarok like that to avoid the error "Could not initialize GLX":

```
QT_XCB_GL_INTEGRATION=none amarok
```

On KDE Neon I tried installing `phonon-backend-gstreamer` and `phonon-backend-vlc`, but nothing changes... Amarok does not play anything.
