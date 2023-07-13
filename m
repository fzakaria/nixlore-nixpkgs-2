From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keyd: add support for multiple configuration in different files
Date: Thu, 13 Jul 2023 13:28:48 +0000
Message-ID: <243271.c1634247494@nixpkgs.nixlore.dev>
In-Reply-To: <243271@nixpkgs.nixlore.dev>
References: <243271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243271#issuecomment-1634247494
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pennae Hi, I reworked the keyd service a bit to add new features. I tested manually and with nixos/test, it works correctly. However, this feature also breaks the old parameters API, so is it worth writing about? If people are using unstable nixos, they will need to change their configuration a bit. How to do it correctly, should I write this to the `23.11 release notes`? Except as stated above this PR is ready for reviewing and merging.


Old API: 
```nix
services.keyd = {
  enable = true;
  ids = ["*"];
  settings = {...};
};
```

Now:
```nix
services.keyd = {
enable = true;
keyboards = {
  default = {
    ids = ["*"];
    settings = {...};
  };
  other_keyboard = {
    ids = ["1234:5678"];
    settings = {...};
  };
};
```

And the last. How to avoid href in document line?
https://github.com/NixOS/nixpkgs/pull/243271/files#diff-24d39c72c95a447767bc244d33dd85eafef2954906458fcb66ae4b85092a10d0R35
I don't want `keyboard' to be a reference, but an indication that a file with that name will be created.
