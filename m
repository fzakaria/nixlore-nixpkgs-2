From: "grische" <grische@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner fails with "Could not find a part of the path '/proc/1/cgroup'"
Date: Fri, 16 Sep 2022 15:21:32 +0000
Message-ID: <191358.c1249497944@nixpkgs.nixlore.dev>
In-Reply-To: <191358@nixpkgs.nixlore.dev>
References: <191358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191358#issuecomment-1249497944
X-GitHub-Login: grische
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@newAM thanks for the suggestion. I added the following
```nix
{
  systemd.services.github-runner.serviceConfig = {
    SupplementaryGroups = [ "docker" ];                                                                                                                                                                                                         
    ProtectControlGroups = pkgs.lib.mkForce false;                                                                                                                                                                                              
    RestrictNamespaces = pkgs.lib.mkForce false;                                                                                                                                                                                              
  };
}
```
and did a `nixos-rebuild test`, but it still seems to cause the same error.
