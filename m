From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5-packages.nix: consistently make all libraries with same qt5 version
Date: Wed, 04 Nov 2020 15:25:42 +0000
Message-ID: <102168.c721797992@nixpkgs.nixlore.dev>
In-Reply-To: <102168@nixpkgs.nixlore.dev>
References: <102168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102168#issuecomment-721797992
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Long term thinking: How about changing a bit the attributes layout to look like this (json5):

```json5
qt5 = {
  // Same as today
  qtbase = ..
  // Other qt modules
  libraries = {
    // All what was previously in libsForQt5
  },
  apps = {
    // the apps from qt5-applications.nix
  }
}
```

And so on, with `qt515` and `qt514` etc.
