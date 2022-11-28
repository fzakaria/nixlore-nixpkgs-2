From: "sneakygecko" <sneakygecko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kate doesn't ask for privileged escalation when editing a file owned by root
Date: Mon, 28 Nov 2022 22:38:10 +0000
Message-ID: <176409.c1329845692@nixpkgs.nixlore.dev>
In-Reply-To: <176409@nixpkgs.nixlore.dev>
References: <176409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176409#issuecomment-1329845692
X-GitHub-Login: sneakygecko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can run kate using sudoedit

In your /etc/nioxos/configuration.nix add the following:

```
  environment.sessionVariables = {
   SUDO_EDITOR= "/run/current-system/sw/bin/kate";
  };
```

and then in a terminal:
`sudoedit /etc/nixos/configuration.nix`

It will show the filename at the to with some random characters in it and the location will /var/tmp/configurationXXXXXXXX.nix but when you save it, it will update the file correctly.
