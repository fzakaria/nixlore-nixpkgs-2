From: "dwagenk" <dwagenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg-agent user services do not work anymore, making it unusable as a ssh-agent
Date: Thu, 02 Feb 2023 09:12:08 +0000
Message-ID: <213794.c1413385427@nixpkgs.nixlore.dev>
In-Reply-To: <213794@nixpkgs.nixlore.dev>
References: <213794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213794#issuecomment-1413385427
X-GitHub-Login: dwagenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am confused. Is this issue about a problem you have or about the upcoming change?

This issue is about the NixOS module for gnupg with NixOS version 22.11

> You cannot use the gpg agent with ssh support and the normal ssh agent.

correct, the ssh-agent provided by ssh itself is dsiabled (`programs.ssh.startAgent = false`), this is solely about gpg agent with ssh support.

> Also are you changing the gpg home directory (.gnupg)

no, this is just left at the default values

> Well, I would have gone the other way around: deprecating the automatic starting of the agent that has been a constant source of pain, but go figure.

I agree, daemons and agents should be mainly configured by the distro, but well, the gnupg project does it this way.

> I have set up a branch using gpgconf [here](https://github.com/NixOS/nixpkgs/compare/master...rnhmjoj:nixpkgs:pr-gnupg) and it seems to be working, so far. I should write a NixOS test to be sure, though.

I'll give it a try. I don't like how it will cause files in the $GPGHOME and thus the users home-directory to be written though. My system is working currently, because I moved my gpg config to home-manager, for which this approach works fine, but NixOS itself having to write config files into the users home directory does not seem right.

home-manager specific details

home manager also ships the deprecated user services, but that's not what makes it work. It works by magic of
```nix
home.sessionVariablesExtra = optionalString cfg.enableSshSupport ''
        if [[ -z "$SSH_AUTH_SOCK" ]]; then
          export SSH_AUTH_SOCK="$(${gpgPkg}/bin/gpgconf --list-dirs agent-ssh-socket)"
        fi
      '';
```
and thus causing the gpg-agent to be started during shell initialization with the following output if the agent is not yet running
```
gpg-connect-agent: no running gpg-agent - starting '/nix/store/2ixfs8a6jb6i9c89maniy4ilhw9mszcz-gnupg-2.3.7/bin/gpg-agent'
gpg-connect-agent: waiting for the agent to come up ... (5s)
gpg-connect-agent: connection to the agent established
```
