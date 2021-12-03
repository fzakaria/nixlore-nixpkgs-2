From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Easier avahi/geoclue/libsecret disabling
Date: Fri, 03 Dec 2021 21:22:49 +0000
Message-ID: <148257.c985836994@nixpkgs.nixlore.dev>
In-Reply-To: <148257@nixpkgs.nixlore.dev>
References: <148257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148257#issuecomment-985836994
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another option would be to use nixpkgs.config to have a global flag to disable libsecret for all packages that use that.

on one hand, I don't think that would be appropriate (there are probably dozens of packages similar to libsecret or geoclue2 which one might want to disable), on the other hand, the following *currently* mostly "just" works:
```nix
  overlays = [(final: prev: {
    withLibsecret = false;
    libsecret = null;
  }];
```

Problem is, that `libsecret=null;` is discouraged because it might break some tools, and `withLibsecret=false;` is discouraged because we want to forbid globally overriding arguments via overlays to circument the inability to properly type-check `callPackage` invocations of packages/argument lists. (I was unable to find the issue where that was mentioned, tho)

btw. the second problem would be easily fixable by simply introducing an `lib.markInjectArg` function, which would be called like
```nix
  overlays = [(final: prev: {
    withLibsecret = lib.markInjectArg false;
  }];
```
and would be used to disable warnings/errors, if an argument is injected that way and by doing this overrides some defaulted arguments (e.g. the ones defined with `? true` or such). 

related: https://github.com/NixOS/nixpkgs/pull/56227
