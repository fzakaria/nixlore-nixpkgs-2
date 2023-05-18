From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `syncthing-init` broke suddenly because failure to connect to 127.0.0.1:8483
Date: Thu, 18 May 2023 20:33:24 +0000
Message-ID: <232679.c1553611596@nixpkgs.nixlore.dev>
In-Reply-To: <232679@nixpkgs.nixlore.dev>
References: <232679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232679#issuecomment-1553611596
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar Please provide enough notice for everyone, this issue is quite hairy.

> Now regarding your issue: nixos-rebuild tries to do it's best when switching generations, but sometimes big rebuilds cannot be switched fully smoothly. Please try to reboot, or at least restart syncthing.service. My intuition tells me that syncthing-init.service didn't run when syncthing's API was ready - although the systemd service itself was running at that point.

Unfortunately, those are all wrong assumptions I think, I do not have a system syncthing service, so this is meaningless. I need to start the user service and then the syncthing-init will still fail, relying on a **system** service.

This is a massive breakage for people having `systemService = false;` in their configuration…

No matter what I do I cannot get syncthing-init to start.
