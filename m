From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meta issue for zoom-us
Date: Tue, 17 Oct 2023 17:29:25 +0000
Message-ID: <107495.c1766862729@nixpkgs.nixlore.dev>
In-Reply-To: <107495@nixpkgs.nixlore.dev>
References: <107495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107495#issuecomment-1766862729
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the following errors when starting Zoom:
```
Can't loadsdh/.config/zoomus.conf
sh: line 1: pactl: command not found                                                                                                                                                                                                                                                                                           
[1017/132356.504977:ERROR:context.cc(151)] The cache_path directory (/nix/store/h7aqjplx1xgac9821zgmkmjgdp5h1ka1-zoom-5.16.1.8561/opt/zoom/sdh/.zoom/data/cefcache) could not be created.
```

Sigin and basic calls still work. However, screen sharing gives an error: pulseaudio required. Also, signin state and presumably other settings are not being saved since it can't find my home folder.

~~Anyone knows what's up?~~

EDIT: Sigh. So turns out the issue was that my home is a symlink. `HOME=/home/sdh zoom` makes it work okay again.
