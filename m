From: "deifactor" <deifactor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lorri: 1.3.1 -> 1.4.0
Date: Tue, 13 Apr 2021 02:36:37 +0000
Message-ID: <119114.c818387803@nixpkgs.nixlore.dev>
In-Reply-To: <119114@nixpkgs.nixlore.dev>
References: <119114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119114#issuecomment-818387803
X-GitHub-Login: deifactor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a nicer way to pull this into my local nixpkgs than copying the newly-fixed package definition wholesale? I tried doing 

```
pkgs.lorri.overrideAttrs (old: {
      version = "1.4.0";
      name = "lorri-1.4.0";
      src = pkgs.fetchFromGitHub {
        owner = "nix-community";
        repo = "lorri";
        rev = "fee4ffac9ee16fc921d413789cc059b043f2db3d";
        sha256 = "sha256:0ix0k85ywlvkxsampajkq521d290gb0n60qwhnk6j0sc55yn558h";
      };
      cargoSha256 = "sha256:1ngn4wnyh6cjnyg7mb48zvng0zn5fcn8s75y88nh91xq9x1bi2d9";
    });
```

but it still seems to try to use the old lorri's source.
