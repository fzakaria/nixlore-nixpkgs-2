From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Is it worth putting a sshfs mount mention in the nixos manual
Date: Sun, 06 Jun 2021 05:54:23 +0000
Message-ID: <125905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125905
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like this with an explanation

```nix
{
  fileSystems.my-mount = {
    device = "${pkgs.sshfsFuse}/bin/sshfs#my-user@example.com:/";
    mountPoint = "/mnt/foo";
    fsType = "fuse";
    options =
      [
        "_netdev" "allow_other" "IdentityFile=/etc/secrets/my-key" "reconnect" "x-systemd.automount"
        # A script to facilitate passing options to ssh, here the port number
        "ssh_command=${pkgs.writeScript "ssh-2222" ''
          exec ${pkgs.openssh}/bin/ssh -p 2222 "$@"
        ''}"
      ];
  };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125905
