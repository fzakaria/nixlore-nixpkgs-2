From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Transmission service fails to start inside a container
Date: Mon, 10 Feb 2025 11:24:14 +0000
Message-ID: <258793.c2647700359@nixpkgs.nixlore.dev>
In-Reply-To: <258793@nixpkgs.nixlore.dev>
References: <258793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258793#issuecomment-2647700359
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leoperegrino I see you encountered this as well :) This is what I currently use.

```nix
  systemd.services.transmission.serviceConfig = {
      RootDirectoryStartOnly = lib.mkForce false;
      RootDirectory = lib.mkForce "";
      PrivateMounts = lib.mkForce false;
      PrivateUsers = lib.mkForce false;
  };
```
