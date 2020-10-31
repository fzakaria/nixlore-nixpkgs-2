From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/security/pam.nix: add enableSSHAgentAuthNoHome
Date: Sat, 31 Oct 2020 12:09:37 +0000
Message-ID: <102187.c719925293@nixpkgs.nixlore.dev>
In-Reply-To: <102187@nixpkgs.nixlore.dev>
References: <102187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102187#issuecomment-719925293
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on sudo on Nightingale. It can prevent sudoing based on just the user-editable files, but you have to be super explicit about it:
```nix
{ lib, ... }:
{
  security.pam.services.sudo = {
    sshAgentAuth = lib.mkForce false;
    sshAgentAuthNoHome = true;
  };
}
```
otherwise you get 2 auth_sufficient lines in /etc/pam.d/sudo. That's because `nixos/modules/security/sudo.nix` enables it for convenience. That is a usability problem in my opinion. This raises the question of what the config generator should do if both sshAgentAuth and sshAgentAuthNoHome are set. I would say it should either inhibit sshAgentAuth and use the stricter setting, or perhaps fail an assert.
