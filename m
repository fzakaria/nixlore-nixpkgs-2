From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [20.09] Build some KDE Applications with Qt 5.15
Date: Fri, 02 Oct 2020 18:47:23 +0000
Message-ID: <98657.c702899094@nixpkgs.nixlore.dev>
In-Reply-To: <98657@nixpkgs.nixlore.dev>
References: <98657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98657#issuecomment-702899094
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why does KDE require multiple versions of Qt? I noticed after rebuilding my system on 20.09 that I now have _three_ different versions of Qt in the system closure, which IMHO is not really an acceptable amount of bloat.

The basic Plasma installation, including the desktop and base applications like Dolphin and Konsole, depends only on Qt 5.12, which is the latest version that is compatible with Plasma and also in Nixpkgs. Some applications may require a newer version (most notably, the KDE PIM suite) and they get the latest compatible version.

> Surely upstream KDE is supposed to build against a single version of Qt?

There is no monolithic KDE upstream; there is the Plasma desktop (which we build with a single Qt version) and there are independent applications. Other distros deal with this by building packages with whatever version of Qt is required and dynamically linking at runtime to whatever version of Qt happens to be in `/usr/lib`. Obviously, that's not an option for us. The alternatives considered were:

1. The present situation: build everything with the latest compatible Qt version.
2. Use Qt 5.15 (the latest) for everything. Drawback: Plasma is pretty broken at runtime. This configuration is not supported upstream.
3. Use Qt 5.12 (LTS) for everything. Drawback: Plasma works, but many KDE PIM applications are broken.
