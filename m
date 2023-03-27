From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-vaapi-driver-0.0.9
Date: Mon, 27 Mar 2023 18:34:51 +0000
Message-ID: <223419.c1485670508@nixpkgs.nixlore.dev>
In-Reply-To: <223419@nixpkgs.nixlore.dev>
References: <223419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223419#issuecomment-1485670508
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems the fix in already merged in master https://github.com/NixOS/nixpkgs/pull/223336
It will make its way to unstable https://nixpk.gs/pr-tracker.html?pr=223336
If, like me, you don't want to wait before being able to rebuild, you can tell nix to fetch nvidia-vaapi-driver from master:
```
let
  master = import (builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/master.tar.gz";
  }) {config = removeAttrs config.nixpkgs.config [ "packageOverrides" ];};
in
{
  nixpkgs.config.packageOverrides = pkgs: {
    nvidia-vaapi-driver = master.nvidia-vaapi-driver;
  };
}
```

PS: took about 20 minutes to build
