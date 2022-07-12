From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: upgrade faust from qt4 to qt5
Date: Tue, 12 Jul 2022 13:42:30 +0000
Message-ID: <180387.c1181776981@nixpkgs.nixlore.dev>
In-Reply-To: <180387@nixpkgs.nixlore.dev>
References: <180387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180387#issuecomment-1181776981
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do I test this? I don't really understand this software.

Create a simple faust program:
```bash
echo "process = _,_; " >> tst.dsp
```
Compile and run it.  This needs access to an alsa sound card, so you need to have either pipewire running or you need bare alsa, iow you need to stop pulse for a moment.
```bash
faust2alqt tst.dsp && ./tst
```
This one needs either pipewire or jack to be running:
```bash
faust2jaqt tst.dsp && ./tst
```
