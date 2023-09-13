From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brscan5: 1.2.9-0 -> 1.3.0-0
Date: Wed, 13 Sep 2023 17:55:42 +0000
Message-ID: <254992.c1718073122@nixpkgs.nixlore.dev>
In-Reply-To: <254992@nixpkgs.nixlore.dev>
References: <254992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254992#issuecomment-1718073122
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The brscan5 nixos test is now failing:
```
nix-build --no-out-link nixos/tests/brscan5.nix
```
The output of `scanimage -L` doesn't include the model number:
```
device `brother5:net1;dev0' is a Brother  
device `brother5:net1;dev1' is a Brother  
```

The tests expect it should look like:
```
device `brother5:net1;dev0' is a Brother b ADS-1200
device `brother5:net1;dev1' is a Brother a ADS-1200
```
