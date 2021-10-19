From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Espanso doesn't run properly
Date: Tue, 19 Oct 2021 16:54:44 +0000
Message-ID: <133107.c946915984@nixpkgs.nixlore.dev>
In-Reply-To: <133107@nixpkgs.nixlore.dev>
References: <133107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133107#issuecomment-946915984
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce, I've been using this user service ever since I made the PR and it's been working flawlessly. (it's the reason why I made it in the first place)

```
[Install]
WantedBy=graphical-session.target

[Service]
ExecStart=/nix/store/7n97pscrlb4c0bc9r5dw51ypj9lq4i3m-espanso-0.7.3/bin/espanso daemon
ExecStop=/nix/store/7n97pscrlb4c0bc9r5dw51ypj9lq4i3m-espanso-0.7.3/bin/espanso stop
Restart=always
RestartSec=3

[Unit]
After=graphical-session-pre.target
After=polybar.service
Description=Espanso text expander
PartOf=graphical-session.target
```
