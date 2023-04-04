From: "GoogleBot42" <GoogleBot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Tue, 04 Apr 2023 05:51:03 +0000
Message-ID: <222536.c1495387336@nixpkgs.nixlore.dev>
In-Reply-To: <222536@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#issuecomment-1495387336
X-GitHub-Login: GoogleBot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 wifi6 is working for me with upstream hostapd as long as `require_he` isn't in the hostapd config file since I think that option is too new.

So wifi6 usage doesn't have to wait for upstream to release a new version maybe this line:
```
require_he=${bool01 radioCfg.wifi6.require}
```
Can be replaced with:
```
${optionalString radioCfg.wifi6.require "require_he=1"}
```
