From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME shell 44 crashes if GNOME boxes from Nix shell installs Debian 11 x86_64 (netinst)
Date: Fri, 21 Apr 2023 12:10:33 +0000
Message-ID: <226355.c1517726151@nixpkgs.nixlore.dev>
In-Reply-To: <226355@nixpkgs.nixlore.dev>
References: <226355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226355#issuecomment-1517726151
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to reproduce it with

```
gdbus call --session -d org.gnome.SessionManager -o /org/gnome/SessionManager -m org.gnome.SessionManager.Inhibit 'org.gnome.Boxes' 'uint32 0' 'Downloading media' 'uint32 0'
```
