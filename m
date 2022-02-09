From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom screen sharing on Gnome wayland
Date: Wed, 09 Feb 2022 13:42:46 +0000
Message-ID: <107233.c1033774703@nixpkgs.nixlore.dev>
In-Reply-To: <107233@nixpkgs.nixlore.dev>
References: <107233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107233#issuecomment-1033774703
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On plasma5 here using zoom with the `--unset XDG_SESSION_TYPE` and I can share only vscode/chromium/mattermost applications but not others (also not the entire screen). I'm guessing these coincidentally all work because they're built using the same web-browser backend magic. My guess that these might be using Xwayland and thus differ from all other apps was somewhat confirmed by being able to share LibreOffice Impress when it was started using `GDK_BACKEND=x11 libreoffice`. It seems that Qt based apps respond to `XDG_SESSION_TYPE=x11`. 
That's a good enough workaround for me until Zoom gets their pipewire solution ready.

In short:

Applications launched via:

```bash
alias zoom-sharing-workaround="XDG_SESSION_TYPE=x11 GDK_BACKEND=x11 "
zoom-sharing-workaround libreoffice
```

Can be shared on a Zoom that's got `XDG_SESSION_TYPE` unset before startup.
