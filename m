From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg-agent user services do not work anymore, making it unusable as a ssh-agent
Date: Tue, 31 Jan 2023 19:10:15 +0000
Message-ID: <213794.c1410923142@nixpkgs.nixlore.dev>
In-Reply-To: <213794@nixpkgs.nixlore.dev>
References: <213794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213794#issuecomment-1410923142
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> gpg-agent stopped working recently

Can you be more specific? If you mean this is an issue on 22.11 I can't reproduce it, I don't know about unstable.

> albeit possibly missing the pinentry program configuration?

Yes, that's the most annoying issue with gpg-agent. As far as I know, there is no system-wide configuration file, so the user service was necessary to set the pinentry program.

> gpg launches gpg-agent as needed and to avoid concurrent launching by other gpg or gpgsm processes, it takes a file system lock during the launch process. systemd does not know about this and we end up with sometimes end up with two gpg-agent processes

Well, I would have gone the other way around: deprecating the automatic starting of the agent that has been a constant source of pain, but go figure.

So, I guess we have implement the services and socket in NixOS, or maybe we could use `gpgconf` in a user activation script.
The second option is intriguing because it's much less work but I don't know how it works exactly, I'll have to look into it.
