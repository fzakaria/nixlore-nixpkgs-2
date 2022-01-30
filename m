From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fake-background-webcam: init at unstable-2023-05-15
Date: Sun, 30 Jan 2022 00:38:41 +0000
Message-ID: <153255.c1025016367@nixpkgs.nixlore.dev>
In-Reply-To: <153255@nixpkgs.nixlore.dev>
References: <153255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153255#issuecomment-1025016367
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pasqui23 From what I see, `nixpkgs#opencv` is [already built](https://github.com/NixOS/nixpkgs/blob/709f7b3c61dfa01db3ddc7356620a9c319a429d1/pkgs/development/libraries/opencv/4.x.nix#L32) with the contrib modules. The `opencv-contrib-python` on pypi is just one of the various builds of [`opencv-python`](https://github.com/opencv/opencv-python/blob/209d32e6cf28bce5246e4214e1aaace08e266343/setup.py#L68). They name the package differently depending on the build options, so when downstream packages like mediapipe want to declare their dependency so that contrib is available, they actually name a different package.

The python modules mediapipe looks for at runtime should be in Nix's `python3Packages.opencv4`. Since you know that, you could just patch their `setup.py` (`requirements.txt`) to look for the distribution that nix provides. That is just `opencv` (instead of `opencv-contrib-python`), as you can infer e.g. from the path `lib/python3.9/site-packages/opencv-4.5.4.dist-info` in the derivation's output

If you had managed to build mediapipe with `python3Packages.opencv` instead of the pypi wheel, I expect it might preferable
