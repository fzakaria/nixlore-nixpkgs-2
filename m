From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] steam: fix proton versions with pressure-vessel
Date: Tue, 02 Mar 2021 00:37:28 +0000
Message-ID: <114024.c788446600@nixpkgs.nixlore.dev>
In-Reply-To: <114024@nixpkgs.nixlore.dev>
References: <114024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114024#issuecomment-788446600
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LuigiPiucco I rebuilt my system and changed my `nixpkgs` input to your branch (https://github.com/LuigiPiucco/nixpkgs/tree/pressure-vessel) it took a while to rebuild and I had to remove `docker-compose` and `onedrived` because they didn't build.

I tried running Call of Duty: Modern Warfare 2 Multiplayer and it produced the exact same error regarding DXVK not finding a video adapter. I tried smcv's suggestion but opening **Help -> System Information** just yielded `CClientJobGatherRuntimeInformation: read output failed` after listing my system specifications.

I tried to call `steam-runtime-system-info` but it wasn't in my path (unsurprisingly) so I did the following hack which I think *should* be equivalent, correct me if I'm wrong:
```
find /nix/store -name steam-runtime-system-info
# Select one of the results
steam-run /nix/store/czdhc6j2ri2axl7bb88093z2y6dakr8i-steam-runtime/amd64/usr/bin/steam-runtime-system-info
```
> Post ~/steam.log in a gist or whatever is most convenient, link it here.

[Here](https://gist.github.com/starcraft66/701bd6ebdad9351ee6015605f10ff7aa)'s a gist of that file and the output from `steam-runtime-system-info`. BTW, this is running with Proton-GE-6.1 but selecting Proton vanilla 5.13 (or any other version of proton) produces the same error:

https://user-images.githubusercontent.com/1858154/109578514-4f267b00-7ac5-11eb-92ff-9e33d55f21dd.png
