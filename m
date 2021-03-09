From: "BBBSnowball" <BBBSnowball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add an option to disable imagick in NextCloud
Date: Tue, 09 Mar 2021 00:56:55 +0000
Message-ID: <115279.c793219732@nixpkgs.nixlore.dev>
In-Reply-To: <115279@nixpkgs.nixlore.dev>
References: <115279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115279#issuecomment-793219732
X-GitHub-Login: BBBSnowball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we still want to test the default option in `basic.nix` so we will need a second configuration that disables imagick. We don't have to start that VM if we only want to check whether imagick is in its closure. As there isn't any test helper for that, we probably don't want to do that though ;-)

see https://github.com/NixOS/nixpkgs/pull/115372/commits/d83a43a396c7ec5ac2cd633262648306e25c6789

Unfortunately, qemu on ARM big.little is too unreliable for the automatic tests because qemu crashes when started on one of the little cores (i.e. 4 out of 6 times). I have done some interactive testing of the above commit but not an automated run. I will have to find some system that is not ARM, not high-security, not already virtualized...
