From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add documentation for the pkgs.portableService tool
Date: Mon, 03 Oct 2022 11:34:58 +0000
Message-ID: <193081.c1265310182@nixpkgs.nixlore.dev>
In-Reply-To: <193081@nixpkgs.nixlore.dev>
References: <193081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193081#issuecomment-1265310182
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would this work with packages that already ship their own systemd units ? 

e.g.  `pkgs.step-ca` has a `$out/lib/systemd/system/step-ca.service` file that in NixOS  module we use as follows:
```
systemd.packages = [ pkgs.step-ca ];
```

Could I do 

```nix
pkgs.portableService {
  pname = pkgs.step-ca.pname;
  version = pkgs.step-ca.version;
  contents = [ pkgs.step-ca ];
}
```

and will it work as expected?

If so it would be nice to add it to the docs
