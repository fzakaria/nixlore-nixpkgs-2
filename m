From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OBS is missing virtual camera functionality
Date: Mon, 01 Jul 2024 10:44:43 +0000
Message-ID: <251655.c2199817969@nixpkgs.nixlore.dev>
In-Reply-To: <251655@nixpkgs.nixlore.dev>
References: <251655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251655#issuecomment-2199817969
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> followed https://nixos.wiki/wiki/OBS_Studio

Please use the official wiki: https://wiki.nixos.org/wiki/OBS_Studio.
 
> but it asked my sudo password
> 
> added
> 
> ```nix
>   security.polkit.extraConfig = ''
>     polkit.addRule(function(action, subject) {
>         if (action.id == "org.freedesktop.policykit.exec" &&
>             action.lookup("program") == "/run/current-system/sw/bin/modprobe" &&
>             subject.isInGroup("users")) {
>             return polkit.Result.YES;
>         }
>     });
>   '';
> ```

This doesn't look very secure. If I understand it correctly, this allows every user of the system to load arbitrary kernel modules.
