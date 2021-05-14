From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disable wg-quick service at startup.
Date: Fri, 14 May 2021 09:41:44 +0000
Message-ID: <122910.c841135469@nixpkgs.nixlore.dev>
In-Reply-To: <122910@nixpkgs.nixlore.dev>
References: <122910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122910#issuecomment-841135469
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Without checking I think you need to force the override as lists are merged (union) by default. So: `wantedBy = lib.mkForce [ ];`
> 
> Hi, thank you so much for your answer. I still don't know why I haven't thought about forcing the merge.
> 
> The `systemctl disable` still throws an error but looks like it will not start at next boot : `Failed to disable unit: File /etc/systemd/system/wg-quick-wg0.service: Read-only file system`
> 
> Will close this issue if the service will not start at next boot.
> 
> 

As far as I know this is "intentional" because lots of things in NixOS are immutable by design. I don't know if there would be a workaround but I don't think so.
