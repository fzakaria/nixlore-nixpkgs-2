From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: electrum: fails to build on x86_64
Date: Sun, 02 Oct 2022 04:16:18 +0000
Message-ID: <193997.c1264545908@nixpkgs.nixlore.dev>
In-Reply-To: <193997@nixpkgs.nixlore.dev>
References: <193997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193997#issuecomment-1264545908
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bisected to:
- good: fd7a18259e351055b656f2cb1260d831edb9dd57
- bad: 8ba120420fbdd9bd35b3a5366fa0206d8c99ade3

that's the staging-next merge though, so a _lot_ of surface area.

however, we appear to address a very similar build failure over in pkgs/development/python-modules/aioesphomeapi/default.nix by doing:
```nix
   postPatch = ''
     substituteInPlace requirements.txt \
       --replace "protobuf>=3.12.2,<4.0" "protobuf>=3.12.2"
   '';
```
i'm not sure how to test this same patch on electrum since it doesn't have any requirements.txt file.
