From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Wed, 11 Aug 2021 08:00:36 +0000
Message-ID: <131928.c896592504@nixpkgs.nixlore.dev>
In-Reply-To: <131928@nixpkgs.nixlore.dev>
References: <131928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131928#issuecomment-896592504
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rpm build failure bisects to 46306d2971bae52201aa8acb8ad694ee1ce523e4
```
git bisect start
# bad: [610ef47b2030813fcc9017eeda5bfd7621851bc3] Merge master into staging-next
git bisect bad 610ef47b2030813fcc9017eeda5bfd7621851bc3
# good: [717538e9082a42d97dce9f53740045a73865b18e] python3Packages.torchvision: added cudaSupport option (#132917)
git bisect good 717538e9082a42d97dce9f53740045a73865b18e
# bad: [caf6816da79bfa18ee50776c755ec57404aa54a6] aspell: fix buffer overflow in objstack
git bisect bad caf6816da79bfa18ee50776c755ec57404aa54a6
# good: [b3d8b04d6a6d0f6f4f84fadc8e72cc51a06965ac] Merge pull request #131535 from r-ryantm/auto-update/at-spi2-core
git bisect good b3d8b04d6a6d0f6f4f84fadc8e72cc51a06965ac
# good: [8ae4b01d9a9987d5a64a6dfe8183014ef00e219c] Merge staging-next into staging
git bisect good 8ae4b01d9a9987d5a64a6dfe8183014ef00e219c
# good: [c09b6109012b2eedaf9c85e9844966e19d7111ce] Merge staging-next into staging
git bisect good c09b6109012b2eedaf9c85e9844966e19d7111ce
# good: [f97fb96ea06132a8a5be528d2151216c8de772e4] python3Packages.scipy: fix build on aarch64-darwin
git bisect good f97fb96ea06132a8a5be528d2151216c8de772e4
# good: [69762341e4a233beaadb12e0962585ecf8446c3f] gnupatch: replace name with pname&version
git bisect good 69762341e4a233beaadb12e0962585ecf8446c3f
# bad: [46306d2971bae52201aa8acb8ad694ee1ce523e4] automake: 1.16.3 -> 1.16.4
git bisect bad 46306d2971bae52201aa8acb8ad694ee1ce523e4
# first bad commit: [46306d2971bae52201aa8acb8ad694ee1ce523e4] automake: 1.16.3 -> 1.16.4
```
