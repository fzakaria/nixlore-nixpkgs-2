From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ddclient.service no longer accepts configFile
Date: Fri, 10 Dec 2021 09:43:17 +0000
Message-ID: <149519.c990785182@nixpkgs.nixlore.dev>
In-Reply-To: <149519@nixpkgs.nixlore.dev>
References: <149519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149519#issuecomment-990785182
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also using the configuration with explicit settings in the service file as newAM instead of the configuration file. I've tried with the ddclient from nixpkgs-unstable, which has the permission fixes (contains the `install --mode=0400` in the `ExecPreStart` script of the ddclient systemd serive), but it doesn't fix the issue.
The issue seems more rooted in the fact, that `/run/ddclient` does not exist. If i execute the `ExecPreStart` script manually:
```
$ /nix/store/kpqhwnq7f1qk3a2d35zbqhz1rir3lcvp-ddclient-prestart
install: reguläre Datei '/run/ddclient/ddclient.conf' kann nicht angelegt werden: No such file or directory
sed: /run/ddclient/ddclient.conf kann nicht gelesen werden: No such file or directory
$ ll /run/ddclient
ls: Zugriff auf '/run/ddclient' nicht möglich: No such file or directory
```
