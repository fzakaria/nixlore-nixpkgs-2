From: "meenzen" <meenzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .NET workloads fail to install
Date: Mon, 01 Dec 2025 11:32:11 +0000
Message-ID: <226107.c3596033208@nixpkgs.nixlore.dev>
In-Reply-To: <226107@nixpkgs.nixlore.dev>
References: <226107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226107#issuecomment-3596033208
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also found out that the packs downloaded for those workloads have /bin/bash hardcoded in the tools.
> 
> You just need to make a symlink to /bin/bash as fastest workaround, and then the publish worked for me.
> 
> It would be nice if someone smarter than me came up with a better solution.
> 
> Right now I’m working with Avalonia, and I just wanted to check how big the Android APK is, and I ended up spending a whole day on it :))

You can use `envfs` to make `/bin/bash` work:

```nix
services.envfs.enable = true;
```
