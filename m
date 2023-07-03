From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: init at 2.16.32
Date: Mon, 03 Jul 2023 20:56:25 +0000
Message-ID: <145678.c1619142915@nixpkgs.nixlore.dev>
In-Reply-To: <145678@nixpkgs.nixlore.dev>
References: <145678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145678#issuecomment-1619142915
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just got off the waitlist and I can confirm that this derivation builds and fully works! The only modification I made was bumping the sha256 and version number:

```
appimageTools.wrapType2 rec {
  name = "beeper";
  version = "3.61.3";

  src = fetchurl {
    url = "https://download.beeper.com/linux/appimage/x64";
    sha256 = "085mdvp05qgwjnbchd641idlrzvchql4a2n84ld6sjgb39y09g7w";
  };
  ...
```

So excited for this @sumnerevans !!! If you have any say over deployment, maybe you could pitch a versioned download url (if you are planning on supporting multiple versions).
