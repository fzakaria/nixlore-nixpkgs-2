From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burpsuite: 2020.1 -> 2021.2.1
Date: Mon, 12 Apr 2021 08:13:06 +0000
Message-ID: <113340.c817592254@nixpkgs.nixlore.dev>
In-Reply-To: <113340@nixpkgs.nixlore.dev>
References: <113340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113340#issuecomment-817592254
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested again on another workstation and indeed I can reproduce the hang. It works fine when I pull it directly from portswigger.net so maybe something like this would be more appropriate anyway:

```
src = fetchurl {
  name = "burpsuite.jar";
  urls = [
    "https://portswigger.net/Burp/Releases/Download?productId=100&version=${version}&type=Jar"
    "https://web.archive.org/web/https://portswigger.net/Burp/Releases/Download?productId=100&version=${version}&type=Jar"
  ];
  sha256 = "0x6x8jq33144wi5x3cf1887hhbmcvgx29n82l114n5f1kirkavxn";
};
```
