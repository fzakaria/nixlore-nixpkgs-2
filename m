From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Drop Qt 5.12 and 5.14
Date: Fri, 18 Nov 2022 13:26:31 +0000
Message-ID: <201765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201765
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have 32 packages that depend on pre-5.15 Qt. Those are (as determined by `rg '\s+(.*) = libsForQt51[24]\.callPackage' --no-line-number -o -r '$1'`):

- [x] antimony (upstream, see https://github.com/mkeeter/antimony/pull/235)
- [x] apmplanner2 https://github.com/NixOS/nixpkgs/pull/203064
- [x] bitcoin-classic https://github.com/NixOS/nixpkgs/pull/202664
- [x] bitcoin-gold https://github.com/NixOS/nixpkgs/pull/202664
- [x] bitcoin-unlimited https://github.com/NixOS/nixpkgs/pull/202664
- [ ] boomerang
- [x] brewtarget https://github.com/NixOS/nixpkgs/pull/203064
- [x] cb2bib https://github.com/NixOS/nixpkgs/pull/203064
- [x] digibyte https://github.com/NixOS/nixpkgs/pull/202664
- [x] digitalbitbox https://github.com/NixOS/nixpkgs/pull/203064
- [ ] fontmatrix
- [ ] foxitreader
- [x] graphia https://github.com/NixOS/nixpkgs/pull/203057
- [x] ipe https://github.com/NixOS/nixpkgs/pull/203064
- [ ] kexi
- [x] kvirc #201771
- [x] mythtv https://github.com/NixOS/nixpkgs/pull/203145
- [x] notepadqq #202075
- [ ] olive-editor
- [x] polyphone #201974 
- [ ] pulseview (upstream, see https://github.com/NixOS/nixpkgs/issues/201765#issuecomment-1320084833)
- [ ] quiterss
- [x] rosegarden https://github.com/NixOS/nixpkgs/pull/203064
- [x] sayonara #202142
- [x] smtube: https://github.com/NixOS/nixpkgs/pull/201770
- [x] subsurface #202145
- [ ] swift-im
- [ ] tony
- [x] vertcoin https://github.com/NixOS/nixpkgs/pull/202664
- [x] wkhtmltopdf https://github.com/NixOS/nixpkgs/pull/203064
- [x] xygrib https://github.com/NixOS/nixpkgs/pull/203058

The old Qt versions are a big maintenance burden, as evidenced by them breaking yet again with https://github.com/NixOS/nixpkgs/pull/200872, and we should really get rid of them.

Ping @NixOS/qt-kde

Also general ping to all the maintainers of affected packages:

- antimony: @rnhmjoj
- apmplanner2: @wucke13
- bitcoin-classic: @jefdaj
- bitcoin-gold: @mmahut
- bitcoin-unlimited: @DmitryTsygankov
- boomerang: @dtzWill
- brewtarget: @mmahut
- cb2bib: @edwtjo
- digibyte: @mmahut
- digitalbitbox: @vidbina
- foxitreader: @p-h, @rhoriguchi
- graphia: @bgamari
- ipe: @ttuegel
- kexi: @zraexy
- kvirc: @suhr
- mythtv: @titanous
- notepadqq: @rszibele
- olive-editor: @balsoft
- polyphone: @Maxdamantus
- pulseview: @bjornfor
- quiterss: @primeos
- rosegarden: @lebastr
- sayonara: @deepfire
- smtube: @vbgl
- subsurface: @mguentner, @adisbladis
- swift-im: @orivej
- tony: @orivej
- vertcoin: @mmahut
- wkhtmltopdf: @jb55
- xygrib: @johannesloetzsch, @SuperSandro2000

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201765
