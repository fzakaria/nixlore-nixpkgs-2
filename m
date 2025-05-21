From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC Desktop Environment
Date: Wed, 21 May 2025 14:42:01 +0000
Message-ID: <259641.c2898221406@nixpkgs.nixlore.dev>
In-Reply-To: <259641@nixpkgs.nixlore.dev>
References: <259641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-2898221406
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that this is caused by `gpg-agent` starting before the graphical session initializes. I'm not sure if this will solve the issue but can you try overriding the `gpg-agent`'s units so that they start after `graphical.target`?
```
systemd.user.services.gpg-agent.after = ["graphical.target"];
systemd.user.sockets.gpg-agent.after = ["graphical.target"];
```
