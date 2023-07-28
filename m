From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ns-usbloader: init at 7.0
Date: Fri, 28 Jul 2023 23:09:26 +0000
Message-ID: <245931.c1656427626@nixpkgs.nixlore.dev>
In-Reply-To: <245931@nixpkgs.nixlore.dev>
References: <245931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245931#issuecomment-1656427626
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Putting this into draft due to the fragile nature of `mvnHash`. I have narrowed the first issue down to a changing maven version `3.9.2` vs `3.9.3` to change the internal dependencies in the `-deps` derivation. Read as minus is removed, plus is added, otherwise it is in both.

```
maven-plugins (-36, 39)
maven-resources-plugin (-3.3.0, +3.3.1)
maven-filtering (-3.3.0, 3.3.1)
plexus-utils (-3.3.0, 3.5.0, 3.5.1)
```
