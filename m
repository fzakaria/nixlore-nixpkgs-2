From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fake-background-webcam: init at unstable-2023-05-15
Date: Sun, 30 Jan 2022 15:18:02 +0000
Message-ID: <153255.c1025165150@nixpkgs.nixlore.dev>
In-Reply-To: <153255@nixpkgs.nixlore.dev>
References: <153255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153255#issuecomment-1025165150
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's because they assume that they are installed on LHS distros without opencv installed, however from the python side they are all drop in replacement for each other

Not quite, if you have `opencv-contrib-python` installed and a package requests `opencv-python` (a strict subset) - pip will fail (that is, it will download and install `opencv-python`; you'll have both packages "installed", and the latter would overwrite files of the former, because pip never checks). Similarly, if you have `opencv-python` installed, and a package (e.g. imgaug) asks for `opencv-python-headless` (strict subset), pip will fail
