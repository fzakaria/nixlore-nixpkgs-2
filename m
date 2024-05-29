From: "juvenn" <juvenn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cni: Cannot use it as nomad plugin
Date: Wed, 29 May 2024 12:54:39 +0000
Message-ID: <247218.c2137347448@nixpkgs.nixlore.dev>
In-Reply-To: <247218@nixpkgs.nixlore.dev>
References: <247218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247218#issuecomment-2137347448
X-GitHub-Login: juvenn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone trying to get Nomad bridge network mode working. It requires `cni-plugins` to be installed, and the Nomad client `cni_path` need to be updated accordingly. Otherwise, Nomad will look for `/opt/cni/bin` by default.

A working config looks like this,
```nix
services.nomad = {
  ...
  extraPackages = with pkgs; [
    cni-plugins
  ];
  settings = {
    client = {
    ...
      cni_path = "${pkgs.cni-plugins}/bin";
    };
  };
}
```

You can ensure it is set by `cat /etc/nomad.json`.
