From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] insync: 3.3.5.40925 -> 3.8.5.50499
Date: Wed, 28 Dec 2022 12:15:56 +0000
Message-ID: <205954.rc1058306306@nixpkgs.nixlore.dev>
In-Reply-To: <205954.rc1057982282@nixpkgs.nixlore.dev>
References: <205954@nixpkgs.nixlore.dev> <205954.rc1057982282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205954#discussion_r1058306306
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/insync/v3.nix b/pkgs/applications/networking/insync/v3.nix
> @@ -3,47 +3,56 @@
> [...]
> +    qtlocation
>      qtwebchannel
>      qtwebengine
>      qtwebsockets
> -    wayland
> -  ];
> +    qtserialport
> +  ]) ++ (with python37Packages; [

Unfortunately insync's pyside plugins are compiled for them:

```
$ find result/lib/insync -name '*37m*' 
result/lib/insync/_struct/cpython-37m-x86_64-linux-gnu
result/lib/insync/_struct/cpython-37m-x86_64-linux-gnu/sotruct.cpython-37m-x86_64-linux-gnu.so
result/lib/insync/lib-dynload/array.cpython-37m-x86_64-linux-gnu.so
...
```

Could try a different binary some day https://www.insynchq.com/downloads/linux#ubuntu. However currently ubuntu the kinetic build is using glibc 2.36.
