From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyqt6: init
Date: Thu, 02 Jun 2022 01:36:04 +0000
Message-ID: <175510.c1144325482@nixpkgs.nixlore.dev>
In-Reply-To: <175510@nixpkgs.nixlore.dev>
References: <175510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175510#issuecomment-1144325482
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao, I've added a hack https://github.com/NixOS/nixpkgs/pull/175510/commits/eeac59597794ba90046847dae895aa2197beb37e to demonstrate the underlying problem

qtbase is being built without passing the proper flags to the configure phase, i.e. the in repo `./configure` script for qtbase has various options such as `-data-dir` which set and install these locations during a build. However, we don't use that script in our build of qtbase currently, instead we let cmake handle the configure phase. ATM, I'm not sure how to pass the equivalent flags to cmake to get it to configure these directories properly.

In particuar, this line in the qtbase package should not be required:
https://github.com/NixOS/nixpkgs/blob/3688fe70f4ddece54a8a468fa90209066675f0e0/pkgs/development/libraries/qt-6/modules/qtbase.nix#L206-L209

If the various directories are setup correctly before the build, they should be installed in the proper places during the `installPhase` automatically, so we can remove and try to convince cmake to configure itself properly instead. _Or_ maybe we should disable the cmake configure phase and use the `./configure` script instead?
