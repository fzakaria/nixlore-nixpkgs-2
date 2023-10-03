From: "JensAc" <JensAc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcpj315w{lpr, -cupswrapper}: init at 1.1.3
Date: Tue, 03 Oct 2023 14:20:36 +0000
Message-ID: <162871.c1745080940@nixpkgs.nixlore.dev>
In-Reply-To: <162871@nixpkgs.nixlore.dev>
References: <162871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162871#issuecomment-1745080940
X-GitHub-Login: JensAc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My configuration looks like this:
```
  services.printing.startWhenNeeded = true;
  services.printing.drivers = with pkgs; [
    (pkgsi686Linux.callPackage ./dcpj315w {}).driver
    (callPackage ./dcpj315w {}).cupswrapper
  ];
```
and, of course, the printer module lives in `dcpj315w`. I hope this helps.
