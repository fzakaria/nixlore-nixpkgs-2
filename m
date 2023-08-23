From: "billksun" <billksun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration tries to stop .mount units and fails
Date: Wed, 23 Aug 2023 20:52:27 +0000
Message-ID: <242737.c1690622775@nixpkgs.nixlore.dev>
In-Reply-To: <242737@nixpkgs.nixlore.dev>
References: <242737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242737#issuecomment-1690622775
X-GitHub-Login: billksun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this error myself. I am unsure of which configuration change caused this. But I was changing `networking` config and I think `nixos-rebuild` was saying some setting conflicts with my `stateVersion`, which was at `20.09`. So I updated to `23.05` and then `nixos-rebuild switch` flashed me this error:

```
Failed to stop -.mount: Job type stop is not applicable for unit -.mount 
```

 before giving me a black screen and send me to the login prompt.
