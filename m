From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zoom-us: 5.9.6.2225 -> 5.10.0.2450
Date: Mon, 04 Apr 2022 19:07:38 +0000
Message-ID: <166085.c1087912044@nixpkgs.nixlore.dev>
In-Reply-To: <166085@nixpkgs.nixlore.dev>
References: <166085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166085#issuecomment-1087912044
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found this, suggesting there may be some ABI issue re:glibc 2.34: https://community.zoom.com/t5/Meetings/Version-5-10-0-crashing-at-startup-on-Fedora-35/td-p/51487 .  We have glibc 2.33 on master and 2.34 on staging, building this with staging to see if that helps, let's see! :)

Actually, while that's still building (gcc 11 too, etc.) I did some testing and found that zoom tried loading libudev but fails and then exits (`strace`, `LD_DEBUG=libs`, and logs, together helped here).  Pushed commit adding the dependency, does that help things for anyone else?
(since it's linux-only in our packaging, I think we don't need to make its use conditional?)

---

FWIW zoom does things like:
```
1651040 13:42:43 execve("/bin/sh", ["sh", "-c", "pacmd list-sinks |grep 'name:\\|module:'"], 0x7ffc5bd280a0 /* 99 vars */ <unfinished ...>
```
Although I think it uses pulse API more directly as well (surely)? But ensuring pacmd is on PATH might be a good idea, I think it is for systems using pulseaudio .
