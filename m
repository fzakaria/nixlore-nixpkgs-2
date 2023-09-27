From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sshd: Specify connection parameters for configuration validation
Date: Wed, 27 Sep 2023 20:53:48 +0000
Message-ID: <256090.c1738063528@nixpkgs.nixlore.dev>
In-Reply-To: <256090@nixpkgs.nixlore.dev>
References: <256090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256090#issuecomment-1738063528
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is my ssh config for the server (my bad for the first time).
```
  # agent can only be started as non root
  programs.ssh.startAgent = true;

  services = {
    openssh = {
      enable = true;
      settings.PermitRootLogin = "prohibit-password";
      settings.KbdInteractiveAuthentication = false;
      settings.PasswordAuthentication = false;
      listenAddresses = [{ addr = "0.0.0.0"; port = 22;} {addr = "[::]"; port = 22;}];
    };
  };
```

nixpkgs is on latest unstable at rev f3dab3509afca932f3f4fd0908957709bb1c1f57
