From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdeApplications.{calendarsupport,kaddressbook} broken on master
Date: Wed, 23 Dec 2020 23:30:04 +0000
Message-ID: <107503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107503
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
These packages fail to build with:
```
/build/kaddressbook-20.08.2/src/printing/mike/mikesstyle.cpp: In member function 'virtual void KABPrinting::MikesStyle::print(const List&, KABPrinting::PrintProgress*)':
/build/kaddressbook-20.08.2/src/printing/mike/mikesstyle.cpp:126:66: error: no matching function for call to 'QPrinter::setPageMargins(int, int, int, int, QPrinter::Unit)'
  126 |     printer->setPageMargins(20, 20, 20, 20, QPrinter::DevicePixel);
      |                                                                  ^
```

https://hydra.nixos.org/build/133580315/nixlog/2
https://hydra.nixos.org/build/133595957/nixlog/2

In turn this breaks everything akonadi-based (kmail, korganizer...)

@ttuegel @vandenoever @nyanloutre

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107503
