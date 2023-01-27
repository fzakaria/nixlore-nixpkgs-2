From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kontact shows up with an empty interface
Date: Fri, 27 Jan 2023 19:19:57 +0000
Message-ID: <190658.c1406970273@nixpkgs.nixlore.dev>
In-Reply-To: <190658@nixpkgs.nixlore.dev>
References: <190658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190658#issuecomment-1406970273
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
org.kde.pim.grantleetheme: Cannot load template "loading_kontact.html" , please check your installation. Tried in these dirs: ("/nix/store/64cqavy49nx3abm1nmx04f8w5pnf5rhb-messagelib-22.12.1/share/messageviewer/about")
Trying to create ksycoca...
kf.service.sycoca: Service type not found: "application/x-rar"
org.kde.pim.grantleetheme: Cannot load template "introduction_kontact.html" , please check your installation. Tried in these dirs: ("/nix/store/64cqavy49nx3abm1nmx04f8w5pnf5rhb-messagelib-22.12.1/share/messageviewer/about")
```

Looks like grantleetheme is looking in the wrong directory for resources. The files do exist in `/nix/store/fay1ljqfrazbv4an7s1kcms7fkzhi371-kontact-22.12.1/share/messageviewer/about/default`. Other package managers would just write the files to the global messageviewer path, but that doesn't work with nix.

There must be some way to make grantlee theme look in the right directory.
