From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Thu, 12 Aug 2021 01:24:31 +0000
Message-ID: <131928.c897274751@nixpkgs.nixlore.dev>
In-Reply-To: <131928@nixpkgs.nixlore.dev>
References: <131928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131928#issuecomment-897274751
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mindavi tracker timeout bisects to d4aeb9634a64be5979422c9add366fc648d04f83
```
git bisect start
# bad: [610ef47b2030813fcc9017eeda5bfd7621851bc3] Merge master into staging-next
git bisect bad 610ef47b2030813fcc9017eeda5bfd7621851bc3
# good: [247b53f48491cdebded4ead91d0a0863961b92d3] hydra-unstable: 2021-05-03 -> 2021-08-11
git bisect good 247b53f48491cdebded4ead91d0a0863961b92d3
# good: [717538e9082a42d97dce9f53740045a73865b18e] python3Packages.torchvision: added cudaSupport option (#132917)
git bisect good 717538e9082a42d97dce9f53740045a73865b18e
# good: [caf6816da79bfa18ee50776c755ec57404aa54a6] aspell: fix buffer overflow in objstack
git bisect good caf6816da79bfa18ee50776c755ec57404aa54a6
# bad: [b68241ff6b4aa0d0b5ed64e0238424dc430995b9] Merge master into staging-next
git bisect bad b68241ff6b4aa0d0b5ed64e0238424dc430995b9
# bad: [07dbd12b8d3625648da153a04131da6e5306e16f] Merge master into staging-next
git bisect bad 07dbd12b8d3625648da153a04131da6e5306e16f
# bad: [d5fde7feb6a9f9eec920d2926d6acc5587225fb5] lvm2: Remove dependency on thin-provisioning-tools
git bisect bad d5fde7feb6a9f9eec920d2926d6acc5587225fb5
# bad: [29bbaa1489e3e3ca79ae8a27f13316e399a0a564] cmake: 3.19.7 -> 3.21.0
git bisect bad 29bbaa1489e3e3ca79ae8a27f13316e399a0a564
# bad: [ea0b0b7d1261929faeecd68da1cfa6fb4cd81702] libidn: 1.37 -> 1.38
git bisect bad ea0b0b7d1261929faeecd68da1cfa6fb4cd81702
# bad: [d4aeb9634a64be5979422c9add366fc648d04f83] libffi: 3.3 -> 3.4.2
git bisect bad d4aeb9634a64be5979422c9add366fc648d04f83
# first bad commit: [d4aeb9634a64be5979422c9add366fc648d04f83] libffi: 3.3 -> 3.4.2
```
