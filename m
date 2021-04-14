From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stretchly is out of date
Date: Wed, 14 Apr 2021 11:47:29 +0000
Message-ID: <119283.c819456317@nixpkgs.nixlore.dev>
In-Reply-To: <119283@nixpkgs.nixlore.dev>
References: <119283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119283#issuecomment-819456317
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @1000101 Thanks for the help so far, but actually, it still doesn't quite work as expected slightly_frowning_face
> The main issue is that the icon doesn't appear anymore (the Stretchly UI is missing).
> This might be related to [hovancik/stretchly#849](https://github.com/hovancik/stretchly/issues/849) and `libappindicator`. I am not sure.
> A .electron-wrapp process does appear to stay running after running `stretchly`.
> 
> It would be nice to have this fixed please - but no pressure, it's really not critical slightly_smiling_face
> I've tried a bit myself, but am mostly making wild guesses, happy to learn from what you might do though.
> 
> If I run `stretchly` I now get the following:
> 
> ```shell
> $ stretchly 
> Stretchly command instance: started
> 
> Error: command /nix/store/dgkyb9r0f4qckh2l7gfrb7hb5drrc4gb-stretchly-1.5.0/share/stretchly/app.asar is not supported
> Forwarding command to main instance
> 16:33:13.568 › Stretchly: loading settings
> 16:33:13.574 › Stretchly: starting Idle time monitoring
> 16:33:13.575 › Stretchly: starting DND monitoring
> (node:4732) electron: The default of contextIsolation is deprecated and will be changing from false to true in a future release of Electron.  See https://github.com/electron/electron/issues/23506 for more information
> ```

@Coda-Coda was it working in v1.2.0? Do you use GNOME, what tray extension do you use? I've had these problems right from the start (no tray icon), but I don't use a tray extension - other than that, it's been working ok - other people reported that tray icon works fine for them, so I didn't dig any deeper than I needed to (core functionality was working and I haven't had the time).

Testing both old and new versions with https://search.nixos.org/packages?channel=20.09&from=0&size=50&sort=relevance&query=gnomeExtensions.appindicator seems to work fine.

So, does this sound familiar? Is this the problem you're currently facing (stretchly running, no tray icon / UI available)? 
What about running `rm -rf ~/.config/Stretchly/` ?
