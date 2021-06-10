From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is it worth putting a sshfs mount mention in the nixos manual
Date: Thu, 10 Jun 2021 19:44:00 +0000
Message-ID: <125905.c858977868@nixpkgs.nixlore.dev>
In-Reply-To: <125905@nixpkgs.nixlore.dev>
References: <125905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125905#issuecomment-858977868
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An improved version:

- You can `system.fsPackages` to install sshfs
- You don't need to change ssh_command to just specify the port
- If you really need to change it, though, you can just escape
  the spaces, no need for a wrapper, which still relies on the
  store path not containing spaces.

```nix
{
  system.fsPackages = [ pkgs.sshfs ];
  fileSystems.wigfrid = {
    device = "my-user@example.com:/my-dir/";
    mountPoint = "/mnt/my-dir";
    fsType = "sshfs";
    options =
      [ "allow_other"          # for non-root access
        "_netdev"              # requires network to mount
        "x-systemd.automount"  # mount on demand

        # The ssh key must not be encrypted, have strict
        # permissions (like 600) and owned by root.
        "IdentityFile=/run/secrets/my-user-ssh-key"

        # Handle connection drops better
        "ServerAliveInterval=15"
        "reconnect"

        # You can specify some of the ssh_config(5)
        # options, for example:
        "ProxyJump=bastion@example.com"
        "Port=22"

        # You can also change the ssh command.
        # Note: in any option spaces must be
        # escaped because it goes to /etc/fstab,
        # a table of space-separated fields.
        (builtins.replaceStrings [" "] ["\\040"]
          "ssh_command=${pkgs.openssh}/bin/ssh -v -L 8080:localhost:80")

        # Uncomment this if you're having a hard time
        # figuring why mounting is failing.
        #"debug"
      ];
  };
}
```

Anyway, yes, it's something I'd like to see documented: it's not exceedingly
difficult to set up, but you end up wasting time figuring out stupid details
like escaping the spaces.
