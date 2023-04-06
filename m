From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't get Zink working
Date: Thu, 06 Apr 2023 06:33:38 +0000
Message-ID: <187791.c1498561126@nixpkgs.nixlore.dev>
In-Reply-To: <187791@nixpkgs.nixlore.dev>
References: <187791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187791#issuecomment-1498561126
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @surfaceflinger @L911P #224857 should fix this, please test if you can

Can't test PR because it's impossible for me to rebuild so many derivations but I tested with

```
LD_LIBRARY_PATH=$(nix eval --raw nixpkgs#vulkan-loader)/lib:$LD_LIBRARY_PATH MESA_LOADER_DRIVER_OVERRIDE=zink glxinfo
```

like it was suggested in #150398 and it's indeed working ❤️ 

Would it be possible for someone to get your PR to rebuild together with mesa 23? Not sure how it exactly works but it seems to me that it'll take some time before your change is live 😕
