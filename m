From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: make sure all config options have the same value
Date: Wed, 10 Jun 2020 16:22:39 +0000
Message-ID: <90065.c642117781@nixpkgs.nixlore.dev>
In-Reply-To: <90065@nixpkgs.nixlore.dev>
References: <90065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90065#issuecomment-642117781
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

without a merge feature, it would be too easy to break kernel configs and one of my goal was to make kernel configs more composable. I believe it's of higher priority to ease enabling stuff vs disabling stuff hence the default merge favors enabling feature. I would say it is mostly a matter of documentation as it should be possible to switch the behavior quite easily (change the order to have "n" first in:
```
          merge = mergeAnswer [ "y" "m" "n" ];
```


whole common-config.nix should be a mkDefault IMO.

If you are interested, I had a roadmap here https://github.com/NixOS/nixpkgs/issues/69014
