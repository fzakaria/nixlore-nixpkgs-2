From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osu-lazer: 2023.301.0 -> 2023.305.0
Date: Tue, 07 Mar 2023 19:58:40 +0000
Message-ID: <219954.c1458759263@nixpkgs.nixlore.dev>
In-Reply-To: <219954@nixpkgs.nixlore.dev>
References: <219954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219954#issuecomment-1458759263
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the work!

I took a look at the sha256 for darwin systems and they are incorrect, the correct ones are:
```
aarch64-darwin = "sha256-nL5j0b4vD/tTYPPBLiMxiPWLHnP5hqco0DJ+7EZRSZY=";
x86_64-darwin = "sha256-Er48BIzJlSzDaGb6IfhZoV62kj5GJ/rw9ifUw+ZCJkc=";
```
About the cause: it seems like darwin systems are using `fetchzip` instead of `fetchurl`, the sha256 output is based on the unpacked file content instead of the zip file's sha256.

This:
```
nix-build -E "(import <nixpkgs> {}).fetchzip {url = \"https://github.com/ppy/osu/releases/download/2023.305.0/osu.app.Intel.zip\"; sha256=\"\"; stripRoot = false; }"
```
gave the correct sha256 but I can't figure out a cleaner way of getting it when running on a non-darwin system.

Any suggestions?
