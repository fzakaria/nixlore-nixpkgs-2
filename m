From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "systemctl reboot" doesn't give programs a chance to ask to save
Date: Thu, 11 Jun 2020 21:00:06 +0000
Message-ID: <90155.c642925513@nixpkgs.nixlore.dev>
In-Reply-To: <90155@nixpkgs.nixlore.dev>
References: <90155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90155#issuecomment-642925513
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is going to depend on what DE you use. Systemd will send a SIGINT to the system processes including display-manager.service. It's up to display-manager to handle exiting your user programs.

I've actually hit a similar but slightly different issue in SDDM/Plasma5 where `systemctl reboot` takes too long. Systemd sees that there are some programs still running under the user and waits for them to quit. Somehow, the display-manager exits without killing those programs. Eventually systemd does reboot, but you have to wait for the 1:30m timeout.
