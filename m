From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `syncthing-init` broke suddenly because failure to connect to 127.0.0.1:8483
Date: Thu, 18 May 2023 20:05:06 +0000
Message-ID: <232679.c1553582517@nixpkgs.nixlore.dev>
In-Reply-To: <232679@nixpkgs.nixlore.dev>
References: <232679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232679#issuecomment-1553582517
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius this was not meant to be a strongly breaking change. Putting a message in [the Discourse thread](https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574/) would have been nice, but I haven't thought about it when I merged the PR. We hoped the module options renaming would be enough. Please forgive us for the inconvenience.

Now regarding your issue: `nixos-rebuild` tries to do it's best when switching generations, but sometimes big rebuilds cannot be switched fully smoothly. Please try to reboot, or at least restart `syncthing.service`. My intuition tells me that `syncthing-init.service` didn't run when `syncthing`'s _API_ was ready - although the systemd service itself was running at that point.

If my guess is correct, your issue might not be strictly due to #226088, but it somehow appeared only now - possibly due to other changes done between your previous NixOS generations - or simply due to the nature of the particular generation switch you made now.
