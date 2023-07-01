From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbovnc: 3.0.1 -> 3.0.3
Date: Sat, 01 Jul 2023 16:06:54 +0000
Message-ID: <235599.c1615976071@nixpkgs.nixlore.dev>
In-Reply-To: <235599@nixpkgs.nixlore.dev>
References: <235599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235599#issuecomment-1615976071
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `turbovnc.passthru.tests` fails.

```
(EE) AIGLX error: dlopen of /var/empty/lib64/dri/swrast_dri.so failed (/var/empty/lib64/dri/swrast_dri.so: cannot open shared object file: No such file or directory)
```

From the CMake build output, this is new:

```
-- XORG_DRI_DRIVER_PATH = /var/empty/lib64/dri
```

Probably related: https://github.com/TurboVNC/turbovnc/commit/c58cdb2b7fe72685f97dee5872336f32a40fa04a
