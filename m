From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: mpvScripts.uosc
Date: Fri, 03 Mar 2023 23:00:14 +0000
Message-ID: <218653.c1454238315@nixpkgs.nixlore.dev>
In-Reply-To: <218653@nixpkgs.nixlore.dev>
References: <218653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218653#issuecomment-1454238315
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use [this](https://git.hrnz.li/Ulli/nixos/src/branch/main/users/profiles/mpv/default.nix#L26) (also note line 95). 

I don't think packaging this as a mpv-script without touching the wrapper is possible since it requires custom fonts, but mpv scripts cannot change the font search path (or select fonts by path). Wrapping mpv again with suitably set `FONTCONFIG_FILE`  works fine though. So I guess we could stuff the neccessary wrapper arguments in passthru and consume them in the wrapper.
