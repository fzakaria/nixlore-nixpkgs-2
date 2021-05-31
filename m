From: "ivan-tkatchev" <ivan-tkatchev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hdf5r broken on 21.11-pre
Date: Mon, 31 May 2021 19:25:26 +0000
Message-ID: <125114.c851645806@nixpkgs.nixlore.dev>
In-Reply-To: <125114@nixpkgs.nixlore.dev>
References: <125114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125114#issuecomment-851645806
X-GitHub-Login: ivan-tkatchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: Something like this works to fix this library
```
  _hdf5r = rPackages.hdf5r.overrideDerivation (a: {
     configureFlags = [ "--with-hdf5=${hdf5.dev}/bin/h5cc" ];
     propagatedBuildInputs = [ hdf5 rPackages.R6 rPackages.bit64 zlib ];
  });

  Rlang = rWrapper.override {
      packages = [ _hdf5r  ];
  };
```
