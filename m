From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Fri, 18 Jul 2025 11:42:14 +0000
Message-ID: <260754.c3089197094@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-3089197094
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Definitely not, that's basically just running as root.

I just described the simpler procedure since the OP seemed to be afraid by more complex operations, but you are right it may not be the best in term of security (but to be honest, most of the time the users changing the `configuration.nix` also have sudo access anyway, and a malware infecting this user can anyway quite easily learn the password, for instance by adding in the path a link to a malicious terminal… so in any case this will lead to root access anyway). What I actually did was adding in my `configuration.nix`:
```
   nix.settings = {
      # Enable flakes and new 'nix' command
      experimental-features = "nix-command flakes";
      # Deduplicate and optimize nix store
      # Add binary cache
      trusted-substituters = [
        "https://nixos-raspberrypi.cachix.org"
      ];
      trusted-public-keys = [
        "nixos-raspberrypi.cachix.org-1:4iMO9LXa8BqhU+Rpg6LQKiGa2lsNh/j2oiYLNOQ5sPI="
      ];
}
```
