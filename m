From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firejail.wrappedBinaries has no effect
Date: Fri, 31 Dec 2021 15:54:27 +0000
Message-ID: <152852.c1003406275@nixpkgs.nixlore.dev>
In-Reply-To: <152852@nixpkgs.nixlore.dev>
References: <152852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152852#issuecomment-1003406275
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://firejail.wordpress.com/documentation-2/firefox-guide/

> by default, a single Firefox process instance handles multiple browser windows. If you already have Firefox running, you would need to use -no-remote command line option, otherwise you end up with a new tab or a new window attached to the existing Firefox process

I believe the same is true for thunderbird. That is, if I already have thunderbird open and then run `firejail thunderbird` (which is essentially all that option does 

https://github.com/NixOS/nixpkgs/blob/2a2ffb13517c34f6c74ef0a18746f546a1e7d0e9/nixos/modules/programs/firejail.nix#L25-L29

a new tab in the already running thunderbird window opens and the the firejail process ends.

However, if I have no instance of thunderbird running, thunderbird stays in firejail as expected.

You could perhaps try the following instead (as suggested by the firejail firefox guide)

```
programs.firejail.enable = true;
programs.firejail.wrappedBinaries = {
  thunderbird = {
    executable = "${lib.getBin pkgs.thunderbird}/bin/thunderbird -no-remote";
    profile = "${pkgs.firejail}/etc/firejail/thunderbird.profile";
  };
};
```
