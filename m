From: "mariaa144" <mariaa144@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild --use-remote-sudo fails with sudo error
Date: Sat, 06 May 2023 12:27:09 +0000
Message-ID: <118655.c1537131599@nixpkgs.nixlore.dev>
In-Reply-To: <118655@nixpkgs.nixlore.dev>
References: <118655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118655#issuecomment-1537131599
X-GitHub-Login: mariaa144
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This can be solved by setting `NIX_SSHOPTS` to `-t`
> 
> It just replies `Pseudo-terminal will not be allocated because stdin is not a terminal.` Adding another `-t` just makes it do nothing
> 
> (Not using google-oslogin)

Adding another `-t` like `NIX_SSHOPTS='-tt' nixos-rebuild` does allow you to enter the password to the remote host. You just cannot see the prompt. Enter your password after the `ssh` command and the remote machine should keep going with the build. 

`nixos-rebuild` doesn't give me any indication of the build running on the remote host. I had to use `--verbose` to know when to enter the password and `htop` on the remote host to verify something was happening.

However, I'm now getting `error: getting status of '/root/[sudo] password for myuser:` which is preventing the build from continuing. This happens on the `nix-copy-closure --from myuser@myhost [sudo] password for myuser:` step.

The only way I could get around the prompt is to set `NOPASSWD` for the user on the remote host. Something like this:
``` nix
security.sudo.extraRules = [
  { users = [ "privileged_user" ];
    commands = [
       { command = "/run/current-system/sw/bin/nix-store" ;
         options = [ "NOPASSWD" ];
      }
    ];
  }
];
```
https://discourse.nixos.org/t/dont-prompt-a-user-for-the-sudo-password/9163/3

`nixos-rebuild` needs to be modified to provide better support for a sudo prompt by the remote host. Right now the remote prompt doesn't work.
