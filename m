From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncthing: service is not marked as failed even when process panics/dies
Date: Sat, 16 Jul 2022 10:58:49 +0000
Message-ID: <181713.c1186152379@nixpkgs.nixlore.dev>
In-Reply-To: <181713@nixpkgs.nixlore.dev>
References: <181713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181713#issuecomment-1186152379
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [upstream service file](https://github.com/syncthing/syncthing/blob/main/etc/linux-systemd/system/syncthing%40.service) contains

```
SuccessExitStatus=3 4
RestartForceExitStatus=3 4
```

whereas the NixOS module contains

```
SuccessExitStatus=2 3 4
RestartForceExitStatus=3 4
```
