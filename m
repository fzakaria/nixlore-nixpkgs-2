From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: libhelium
Date: Fri, 25 Aug 2023 06:40:34 +0000
Message-ID: <250997.c1692847442@nixpkgs.nixlore.dev>
In-Reply-To: <250997@nixpkgs.nixlore.dev>
References: <250997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250997#issuecomment-1692847442
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I am not sure what you mean here, so to be brief are you not able to build libbismuth on https://github.com/Ashvith10/nixpkgs/commit/0cbf362922d698804536635ce13ded6730b061b0 (or since you mention https://github.com/mesonbuild/meson/issues/7453 are you doing cross compiling stuff here)? Adding `python3` to `nativeBuildInputs` and adding

```nix
postPatch = ''
  patchShebangs src/gen-public-types.py
'';
```

is enough for me to get this built (natively).


(It will be nice to provide build logs when possible for easier triage)
