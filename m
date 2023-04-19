From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: davinci-resolve
Date: Wed, 19 Apr 2023 18:50:13 +0000
Message-ID: <226671.c1515211013@nixpkgs.nixlore.dev>
In-Reply-To: <226671@nixpkgs.nixlore.dev>
References: <226671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226671#issuecomment-1515211013
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think #223803 is still valid. Looking at the build logs im seeing the following:

```log
davinci-resolve> ++ appimage-run ./DaVinci_Resolve_17.4.3_Linux.run -i -y -n -C /nix/store/cmk9srlyrxj5081zq0jvrx98114i739r-davinci-resolve-17.4.3
davinci-resolve> Uncompress DaVinci_Resolve_17.4.3_Linux.run of type 02 @ offset 190880
davinci-resolve> DaVinci_Resolve_17.4.3_Linux.run is now installed in /build/home/.cache/appimage-run/0942a051d270a19f39d312a347c8cd0ebf45327aed008646f99d7bff78d5d8c4
davinci-resolve> This will install DaVinci Resolve on this computer
davinci-resolve> #Starting DaVinci Resolve install
davinci-resolve> Linux localhost 5.15.94 #1-NixOS SMP Tue Feb 14 18:18:05 UTC 2023 x86_64 GNU/Linux
davinci-resolve> Install Location : /nix/store/cmk9srlyrxj5081zq0jvrx98114i739r-davinci-resolve-17.4.3
davinci-resolve> User ID: 0
davinci-resolve> User Home: /build
davinci-resolve> Error: Installer failed
davinci-resolve>  Failed to copy file: share
davinci-resolve> ++ mkdir -p /nix/store/cmk9srlyrxj5081zq0jvrx98114i739r-davinci-resolve-17.4.3/configs /nix/store/cmk9srlyrxj5081zq0jvrx98114i739r-davinci-resolve-17.4.3/DolbyVision /nix/store/cmk9srlyrxj5081zq0jvrx98114i739r-davinci-resolve-17.4.3/easyDCP /nix/store/cmk9srlyrxj5081zq0jvrx98114i739r-davinci-resolve-17.4.3/Fairlight /nix/store/cmk9srlyrxj5081zq0jvrx98114i739r-davinci-resolve-17.4.3/GPUCache /nix/store/cmk9srlyrxj5081zq0jvrx98114i739r-davinci-resolve-17.4.3/logs /nix/store/cmk9srlyrxj5081zq0jvrx98114i739r-davinci-resolve-17.4.3/Media '/nix/store/cmk9srlyrxj5081zq0jvrx98114i739r-davinci-resolve-17.4.3/Resolve Disk Database' /nix/store/cmk9srlyrxj5081zq0jvrx98114i739r-davinci-resolve-17.4.3/.crashreport /nix/store/cmk9srlyrxj5081zq0jvrx98114i739r-davinci-resolve-17.4.3/.license /nix/store/cmk9srlyrxj5081zq0jvrx98114i739r-davinci-resolve-17.4.3/.LUT
davinci-resolve> ++ runHook postInstall
```

Still looking into it, maybe an issue with appimage
