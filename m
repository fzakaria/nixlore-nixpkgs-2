From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yambar: build with dual support, both wayland and x11
Date: Fri, 19 Nov 2021 22:52:31 +0000
Message-ID: <146568.c974524162@nixpkgs.nixlore.dev>
In-Reply-To: <146568@nixpkgs.nixlore.dev>
References: <146568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146568#issuecomment-974524162
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it is preferable to enable only one backend by default and have another package in all-packages.nix for enabling the wayland backend

@mhwombat I think you misunderstood my comment, the PR is perfectly valid. You only need to change the `waylandSupport` to be false by default(yambar-wayland already overrides the flag so no need to change all-packages.nix) to align with the structure of other dual backend packages. I apologize for the confusion.

For example:
https://github.com/NixOS/nixpkgs/blob/24528474d2b3370f2f23879a557ae2cc92a5d50b/pkgs/tools/security/pass/default.nix#L7
nixpkgs/pkgs/top-level/all-packages.nix
```nix
...
pass-wayland = callPackage ../tools/security/pass {
  waylandSupport = true;
  pass = pass-wayland;
};
...
```

https://github.com/NixOS/nixpkgs/blob/24528474d2b3370f2f23879a557ae2cc92a5d50b/pkgs/applications/networking/browsers/firefox/wrapper.nix#L23-L34
nixpkgs/pkgs/top-level/all-packages.nix
```nix
...
firefox-wayland = wrapFirefox firefox-unwrapped { forceWayland = true; };
...
```
