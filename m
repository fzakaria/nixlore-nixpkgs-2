From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `syncthing-init` broke suddenly because failure to connect to 127.0.0.1:8483
Date: Fri, 19 May 2023 13:29:21 +0000
Message-ID: <232679.c1554580347@nixpkgs.nixlore.dev>
In-Reply-To: <232679@nixpkgs.nixlore.dev>
References: <232679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232679#issuecomment-1554580347
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So my take on this is, since there was neither folders, devices or anything else set, the old check just skipped creating the service, so raito never had the syncthing-init service until we merged this PR, which played with the mkIf logic and now it's enabled by default and breaking things.

I still don't understand why `syncthing-init.service` fails when `systemService == false`. What if someone wishes to set `systemService` but still set some `service.syncthing.settings` -  I don't think we should change the `mkIf` logic in https://github.com/NixOS/nixpkgs/pull/232705. I do think this logic should documented though, such that users like @RaitoBezarius will be able to disable `syncthing-init.service` if it causes them issues they don't want to debug.
