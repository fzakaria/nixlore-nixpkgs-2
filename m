From: "Jackaed" <Jackaed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel Lockdown is not enabled
Date: Thu, 08 Feb 2024 17:33:05 +0000
Message-ID: <251159.c1934619047@nixpkgs.nixlore.dev>
In-Reply-To: <251159@nixpkgs.nixlore.dev>
References: <251159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251159#issuecomment-1934619047
X-GitHub-Login: Jackaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that if you want kernel lockdown, then you can enable it using a dummy kernel patch:

```nix
boot = {
   kernelPatches = [{
     name = "kernel-lockdown";
     patch = null;
     extraConfig = ''
       SECURITY_LOCKDOWN_LSM y
       MODULE_SIG y
     '';
   }];
};
```

I think it's really, really dumb that this can't be enabled without this patch - particularly now that lanzaboote exists. Issue with using this dummy patch is that it means you have to compile the kernel every time there's a kernel update.

At the very least, it would be nice to have a build in nixpkgs that has this patch enabled (i.e. add an enableLockdown setting for all kernel builds) so it doesn't take 40 minutes for me to update every time there's a new version released.
