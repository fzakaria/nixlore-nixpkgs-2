From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird, thunderbird-bin: 78.3.1 -> 78.3.2
Date: Fri, 09 Oct 2020 23:05:40 +0000
Message-ID: <100079.c706437567@nixpkgs.nixlore.dev>
In-Reply-To: <100079@nixpkgs.nixlore.dev>
References: <100079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100079#issuecomment-706437567
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thunderbird has been crashing on me every once in a while on startup or later during usage, but that isn't directly related to this specific version. Anyway, it happend to me twice while starting the binary from the `thunderbird` package on wayland (sway).
```
[nix-shell:~/.cache/nixpkgs-review/pr-100079]$ ./results/thunderbird/bin/thunderbird 
[calBackendLoader] Using Thunderbird's libical backend
console.debug: "Successfully loaded OpenPGP library librnp.so from /nix/store/jnhnfnzszj1ygnaa8k030hfl41f95r1h-thunderbird-78.3.2/lib/thunderbird/librnp.so"
console.debug: "public keys: 29, secret keys: 2"
console.debug: "2 protected and 0 unprotected keys"
console.log: (new Error("Cannot load required OTR library", "resource:///modules/OTRLib.jsm", 75))
Gdk-Message: 01:00:44.429: Error 32 (Broken pipe) dispatching to Wayland display.

[nix-shell:~/.cache/nixpkgs-review/pr-100079]$ ./results/thunderbird/bin/thunderbird 
[calBackendLoader] Using Thunderbird's libical backend
console.debug: "Successfully loaded OpenPGP library librnp.so from /nix/store/jnhnfnzszj1ygnaa8k030hfl41f95r1h-thunderbird-78.3.2/lib/thunderbird/librnp.so"
console.debug: "public keys: 29, secret keys: 2"
console.debug: "2 protected and 0 unprotected keys"
console.log: (new Error("Cannot load required OTR library", "resource:///modules/OTRLib.jsm", 75))
console.error: Lightning: 
  [calCachedCalendar] replay action failed: <unknown>, uri=https://davical.darmstadt.ccc.de/public.php/foo/bar/, result=2147500037, operation=[xpconnect wrapped calIOperation]

(thunderbird:604): GLib-GIO-WARNING **: 01:01:02.956: Failed to execute child process “update-desktop-database” (No such file or directory)
Gdk-Message: 01:01:18.131: Error reading events from display: Broken pipe
```
I wonder if thunderbird should depend on `desktop-file-utils`. And then there is this odd error about being unable to load an OTR library.

The latter error does not appear on the `thunderbird-bin` package.

Once up both versions do work.
