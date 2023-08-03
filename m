From: "brynedwards" <brynedwards@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keyd: keyboard specific configuration
Date: Thu, 03 Aug 2023 13:44:45 +0000
Message-ID: <241867.c1664012239@nixpkgs.nixlore.dev>
In-Reply-To: <241867@nixpkgs.nixlore.dev>
References: <241867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241867#issuecomment-1664012239
X-GitHub-Login: brynedwards
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I am using keyd and NixOS unstable. I updated my `configuration.nix` to account for the changes related to this issue. I then ran `sudo nixos-rebuild test --recreate-lock-file` and my built-in laptop keyboard, which I use keyd with, stopped responding to input. I plugged in an external keyboard, which worked fine, and had a look at the systemd logs for keyd.service and the new configuration files. I did not see anything unusual. I then ran `sudo systemctl restart keyd.service` and my keyboard started working again. I can consistently reproduce this by rebooting and re-running the above command.

If anyone else has this issue and doesn't have an external keyboard handy, I suggest trying the following steps, as these also allowed me to update without disabling my keyboard:
1. Comment out the `services.keyd.*` portion of your NixOS config.
2. Run NixOS update command e.g. `sudo nixos-rebuild test --recreate-lock-file`
3. Uncomment `services.keyd.*` portion and run `sudo nixos-rebuild test` again

As for the new configuration: I have not tested the multi-file configuration properly as I only use it for my laptop keyboard but the new file layout looks correct 👍.
