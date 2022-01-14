From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord fails to launch under firejail
Date: Fri, 14 Jan 2022 08:09:38 +0000
Message-ID: <153430.c1012899121@nixpkgs.nixlore.dev>
In-Reply-To: <153430@nixpkgs.nixlore.dev>
References: <153430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153430#issuecomment-1012899121
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is happening because `/etc/fonts` is a symlink. firejail's `private-etc` directive puts it at `/etc/fonts/fonts`.
A hacky workaround:
```nix
  environment.etc."firejail/discord-common.local" = {
    text = ''
      env FONTCONFIG_PATH=/etc/fonts/fonts
    '';
    mode = "0644";
  };
```
