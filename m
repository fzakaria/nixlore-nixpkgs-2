From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin segmentation fault
Date: Tue, 01 Mar 2022 18:58:02 +0000
Message-ID: <146401.c1055755932@nixpkgs.nixlore.dev>
In-Reply-To: <146401@nixpkgs.nixlore.dev>
References: <146401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146401#issuecomment-1055755932
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just bumped into this. Defining

```
environment.systemPackages = with pkgs; [
  (tor-browser-bundle-bin.override {
    useHardenedMalloc = false;
   })
];
```
from the above discourse thread resolved the issue.
