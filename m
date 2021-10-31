From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profiles/all-hardware.nix: add reset-raspberry for USB on RPi 4
Date: Sun, 31 Oct 2021 09:47:21 +0000
Message-ID: <143885.c955668467@nixpkgs.nixlore.dev>
In-Reply-To: <143885@nixpkgs.nixlore.dev>
References: <143885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143885#issuecomment-955668467
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also tested building the LTS kernel variant of the image. It builds, as `modules-closure.sh` handles built-in vs. module. However, you would be right that it'll break if using older kernel (the option seems to be added in 5.10). Is it a supported usecase of `all-hardware.nix` profile?

As for the name of thing: well, it seems like the sole purpose of the module at the moment is to trigger USB chip firmware load, so I guess it's fine under this category. Alternatively, I guess we could call it "platform driver"?
