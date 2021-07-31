From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvarlink: init at 22
Date: Sat, 31 Jul 2021 11:11:50 +0000
Message-ID: <131955.c890332011@nixpkgs.nixlore.dev>
In-Reply-To: <131955@nixpkgs.nixlore.dev>
References: <131955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131955#issuecomment-890332011
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would also suggest:

```nix
  passthru = {
    # Allow automatic updates via r-ryantm.
    updateScript = nix-update-script {
      attrPath = pname;
    };

    tests = {
      version = testVersion {
        package = libvarlink;
        command = "varlink --version";
      };
    };
  };
```

For this to work you need to add `nix-update-script, testVersion, libvarlink` to the parameters of the derivation.
