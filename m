From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PulseAudio doesn't start because of malloc assertion failure after 21.11 update
Date: Sat, 26 Mar 2022 10:59:55 +0000
Message-ID: <165418.c1079662227@nixpkgs.nixlore.dev>
In-Reply-To: <165418@nixpkgs.nixlore.dev>
References: <165418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165418#issuecomment-1079662227
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hqurve Thank you! The following (or a subset of it; the daemon-reload was probably unnecessary) fixed my system:

```
mv ~/.config/pulse{,.old}
systemctl --user daemon-reload
systemctl --user restart pulseaudio
```
