From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/security/wrappers: make well-typed
Date: Sun, 19 Sep 2021 09:49:24 +0000
Message-ID: <126289.c922445685@nixpkgs.nixlore.dev>
In-Reply-To: <126289@nixpkgs.nixlore.dev>
References: <126289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126289#issuecomment-922445685
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixpkgs.overlays = [
>   (self: super: {
>     netdata = super.netdata.override {
>       withIpmi = false;
>       withDebug = false;
>     };
>   })
> ];

The netdata module, by deault, creates a wrapper for this plugin: if you remove it, the wrapper fails to build and rightly so. Before this change the activation script would produce a broken wrapper:
```
/run/wrappers/bin/freeipmi.plugin: cannot run `/nix/store/.../netdata-1.31./libexec/netdata/plugins.d/freeipmi.plugin.org: No such file or directory
```

If you really need to do this, you have to add an option to `services.netdata` for disabling plugins, which overrides the package and disable the creation of the wrapper.
