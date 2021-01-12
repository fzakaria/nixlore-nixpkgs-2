From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Bad file descriptor" and "Too many open files"
Date: Tue, 12 Jan 2021 00:17:33 +0000
Message-ID: <101459.c758306434@nixpkgs.nixlore.dev>
In-Reply-To: <101459@nixpkgs.nixlore.dev>
References: <101459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101459#issuecomment-758306434
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just encountered this when deploying to some random KVM guest with NixOps. You can increase the limits as proposed [here](https://github.com/NixOS/nixos/issues/293#issuecomment-234194392):
```nix
  security.pam.loginLimits = [{
    domain = "*";
    type = "soft";
    item = "nofile";
    value = "4096";
  }];
  ```
