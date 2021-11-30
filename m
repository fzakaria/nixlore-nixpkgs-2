From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgphoto2: fix build of all camlibs
Date: Tue, 30 Nov 2021 16:54:38 +0000
Message-ID: <147827.c982826228@nixpkgs.nixlore.dev>
In-Reply-To: <147827@nixpkgs.nixlore.dev>
References: <147827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147827#issuecomment-982826228
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkg-config needs to be in _both_ depsBuildBuild and nativeBuildInputs.
The first is a pkg-config for build dependencies, and the second is for
host dependencies.

You can test by building pkgsCross.aarch64-multiplatform.libgphoto2 :)
