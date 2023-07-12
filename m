From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thunderbird: 102.13.0 -> 115.0
Date: Wed, 12 Jul 2023 13:08:45 +0000
Message-ID: <242970.c1632500188@nixpkgs.nixlore.dev>
In-Reply-To: <242970@nixpkgs.nixlore.dev>
References: <242970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242970#issuecomment-1632500188
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got a minimal reproduce of the output, but the result does not seem to differ on icu72
```cpp
#include <unicode/vtzone.h>
#include <unicode/ustream.h>
#include <iostream>

int main() {
  auto* icuTimezone = icu::VTimeZone::createVTimeZoneByID("Asia/Shanghai");
  icu::UnicodeString vtimezoneDef;
  UErrorCode err = U_ZERO_ERROR;
  icuTimezone->write(vtimezoneDef, err);
  std::cout << vtimezoneDef << std::endl;
}

```
