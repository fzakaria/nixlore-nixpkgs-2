From: "edude03" <edude03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin: Big Sur-compatible stdenv bootstrap
Date: Mon, 28 Dec 2020 19:34:41 +0000
Message-ID: <107013.c751839129@nixpkgs.nixlore.dev>
In-Reply-To: <107013@nixpkgs.nixlore.dev>
References: <107013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107013#issuecomment-751839129
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/code/nixpkgs]$ neofetch
                    'c.          edude03@Michaels-BaeBook.local
                 ,xNMM.          ------------------------------
               .OMMMMo           OS: macOS Big Sur 10.16 20C69 x86_64
               OMMM0,            Host: MacBookPro16,1
     .;loddo:' loolloddol;.      Kernel: 20.2.0
   cKMMMMMMMMMMNWMMMMMMMMMM0:    Uptime: 13 days, 18 hours, 51 mins
 .KMMMMMMMMMMMMMMMMMMMMMMMWd.    Packages: 3 (brew), 44 (nix-user)
 XMMMMMMMMMMMMMMMMMMMMMMMX.      Shell: bash 4.4.23
;MMMMMMMMMMMMMMMMMMMMMMMM:       Resolution: 3072x1920
:MMMMMMMMMMMMMMMMMMMMMMMM:       DE: Aqua
.MMMMMMMMMMMMMMMMMMMMMMMMX.      WM: Quartz Compositor
 kMMMMMMMMMMMMMMMMMMMMMMMMWd.    WM Theme: Blue (Light)
 .XMMMMMMMMMMMMMMMMMMMMMMMMMMk   Terminal: iTerm2
  .XMMMMMMMMMMMMMMMMMMMMMMMMK.   Terminal Font: MesloLGLForPowerline-Regular 12
    kMMMMMMMMMMMMMMMMMMMMMMd     CPU: Intel i9-9880H (16) @ 2.30GHz
     ;KMMMMMMMWXXWMMMMMMMk.      GPU: Intel UHD Graphics 630, AMD Radeon Pro 5500M
       .cooc,.    .,coo:.        Memory: 19390MiB / 32768MiB
  ```

Thank you @thefloweringash & @LnL7 using this branch I can _finally_ run nix on a clean OSX Big Sur Install 🙏🏽 it's a Christmas miracle 🎄

I ran `NIX_PATH=nixpkgs=$PWD nix-shell -p nix-info neofetch -j 16` with this branch and it finally works. Though minor note - with the `-j 16` it bombed at about 70% of the way (estimate) due to an automake error. AFAICT this shouldn't happen, and it went away when I ran it again without `-j 16` but I figured I should mention it.
