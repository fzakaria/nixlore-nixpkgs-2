From: "mayl" <mayl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Thu, 07 Sep 2023 14:10:42 +0000
Message-ID: <225513.c1710226477@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1710226477
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @thomasjm - reading [here](https://nixos.wiki/wiki/OpenGL) I think the issue is we need a way to add "/run/opengl-driver/lib:/run/opengl-driver-32/lib" to LD_LIBRARY_PATH.  I don't think the `extraLibs` argument is going to work for this, because you need to link against the system installed driver - not the one which happens to be in the nixpkgs you use when you build with Julia.

Experimenting with setting LD_LIBRARY_PATH manually before running a `Julia.withPackages` has gotten me to a gui window, but I have not yet tested that the rest of the application works.
