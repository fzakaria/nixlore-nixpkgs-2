From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: 7.3.1 -> 7.3.2
Date: Fri, 17 Dec 2021 09:23:18 +0000
Message-ID: <150866.c996562817@nixpkgs.nixlore.dev>
In-Reply-To: <150866@nixpkgs.nixlore.dev>
References: <150866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150866#issuecomment-996562817
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says `gradle: 7.3.1 -> 7.3.2` 5fed9ba8e867cbd5a59255f49abefffdf612cf45 broke `pdftk` on `master` (a `diffoscope` dependency):

```
$ nix build -f. pdftk -L
...
pdftk> FAILURE: Build failed with an exception.
pdftk> * What went wrong:
pdftk> A problem occurred configuring root project 'pdftk'.
pdftk> > Could not resolve all files for configuration ':classpath'.
pdftk>    > Could not find org.apache.logging.log4j:log4j-core:2.16.0.
pdftk>      Searched in the following locations:
...
```

https://hydra.nixos.org/log/1bpzawlbqs0jv09axavb8zg1ym74b3ig-pdftk-3.2.1.drv
