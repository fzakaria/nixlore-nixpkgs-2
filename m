From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wine{Unstable,Staging}: 5.20 -> 5.21 / wineStable: 5.0.2 -> 5.0.3 / airwave: mark as broken
Date: Wed, 11 Nov 2020 15:37:17 +0000
Message-ID: <103233.c725492982@nixpkgs.nixlore.dev>
In-Reply-To: <103233@nixpkgs.nixlore.dev>
References: <103233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103233#issuecomment-725492982
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pstn Unfortunately I don't have airwave on my system usually, so I don't have the old SDK sources in my store.
But maybe this helps: if I look at https://github.com/psycha0s/airwave the README consistently mentions VST3 instead of VST2, so maybe the fix is to set
```
- cmakeFlags = [ "-DVSTSDK_PATH=${vst-sdk}/VST2_SDK" ];
+ cmakeFlags = [ "-DVSTSDK_PATH=${vst-sdk}/VST3_SDK" ];
```
in airwave?
