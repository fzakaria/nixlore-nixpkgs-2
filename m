From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nouveau segfault when launching X11 Display Manager
Date: Sat, 30 Apr 2022 02:01:48 +0000
Message-ID: <170856.c1113890798@nixpkgs.nixlore.dev>
In-Reply-To: <170856@nixpkgs.nixlore.dev>
References: <170856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170856#issuecomment-1113890798
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having a simliar issue, except I don't have NVIDIA. I am using a Thinkpad E580 with an  i7-8550U, AMD ATI Radeon RX 550 (dedicated gpu), and an Intel UHD Graphics 620 (intergrated gpu). I've had many issues with this AMD gpu, so I just assumed it was something to do with that and didn't open an issue here. However, there is clearly something else happening here.

I am currently bisecting nixpkgs to find which commit is causing the breakage, and am up to 91 commits. I'll post the commit here once I find it.

Bisect log so far (skipping commits if a system dependency cannot build)
<pre>`git bisect start
# good: [34b15bb8350943c1652082fe58dcc99884193a0d] Merge pull request #166868 from spencerjanssen/azuredatastudio-1.35.1
git bisect good 34b15bb8350943c1652082fe58dcc99884193a0d
# bad: [8169990346fcd3aeb81222b7dcb70a00750d8f9f] Merge pull request #169604 from lourkeur/update/chia-plotter
git bisect bad 8169990346fcd3aeb81222b7dcb70a00750d8f9f
# bad: [e22337c8707f42e21938dc729643fa8904d33aeb] Merge pull request #169064 from superherointj/package-flyctl-0.0.320
git bisect bad e22337c8707f42e21938dc729643fa8904d33aeb
# skip: [ba47e59440bbcfd1f769600783331f4cb4c95bbe] python3Packges.websocket: add missing six dependency
git bisect skip ba47e59440bbcfd1f769600783331f4cb4c95bbe
# skip: [214d151733609316e45aaf60d95c0ac6b43707ae] python3Packages.rich: 12.0.1 -> 12.2.0
git bisect skip 214d151733609316e45aaf60d95c0ac6b43707ae
# good: [5c09c15d92012cd1436b3a9564fbeee0115fd7e7] python310Packages.casbin: 1.15.4 -> 1.15.5
git bisect good 5c09c15d92012cd1436b3a9564fbeee0115fd7e7
# skip: [b8ceeba7ef81fc7313d5026b6027ff282bdb472c] python3Packages.grpcio-status: 1.44.0 -> 1.45.0
git bisect skip b8ceeba7ef81fc7313d5026b6027ff282bdb472c
# good: [03b2a0221cec97b8e1e8158f12d98c4f9cd1e87f] python310Packages.types-dateutil: 2.8.10 -> 2.8.11
git bisect good 03b2a0221cec97b8e1e8158f12d98c4f9cd1e87f
# skip: [7fc6852dbfa61c86021292e6c9cf99cd764f615a] python3Packages.google-cloud-testutils: propagate packaging
git bisect skip 7fc6852dbfa61c86021292e6c9cf99cd764f615a
# skip: [982aabffb59a4aa75363bb3d316decfe9f82a8dd] xorg.xf86videonouveau: 1.0.17 -> 3ee7cbca8f9144a3bb5be7f71ce70558f548d268
git bisect skip 982aabffb59a4aa75363bb3d316decfe9f82a8dd
# bad: [11b544c084934389a89fc9b8d0a0ddb78cb6b366] python310Packages.symengine: move patching to right phase
git bisect bad 11b544c084934389a89fc9b8d0a0ddb78cb6b366
# bad: [1c0229dbfdacabcffd279cca17007620ace15106] Merge staging-next into staging
git bisect bad 1c0229dbfdacabcffd279cca17007620ace15106
# good: [e2d150f6b17175c16b8bfeb452790efb1170bf44] Merge pull request #134917 from NixOS/binutils-2.37
git bisect good e2d150f6b17175c16b8bfeb452790efb1170bf44
# bad: [01b0aa0bc6daaa14f08801d90a806afdce1f234f] Merge staging-next into staging
git bisect bad 01b0aa0bc6daaa14f08801d90a806afdce1f234f</pre>`
