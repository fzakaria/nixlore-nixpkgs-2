From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xkbvalidate doesn't really validate model/layout very well
Date: Fri, 22 Jul 2022 01:19:51 +0000
Message-ID: <182408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182408
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

It seems that xkbvalidate doesn't really validate the model/layout/variant/options parameters very carefully:

```
$ xkbvalidate dvorak dvorak dvorak dvorak ; echo $?
0
```

if this had validated more carefully, I would have caught this problem much sooner:

```diff
- services.xserver.layout = "dvorak";
+ services.xserver.layout = "us";
+ services.xserver.xkbVariant = "dvorak";
```

### Expected behavior

I'd expect xkbvalidate to complain about bogus layouts.

### Notify maintainers

cc @aszlig

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182408
