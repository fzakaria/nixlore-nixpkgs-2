From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/spamassassin: Avoid network dependency on boot
Date: Wed, 06 Jan 2021 05:33:15 +0000
Message-ID: <103902.c755089867@nixpkgs.nixlore.dev>
In-Reply-To: <103902@nixpkgs.nixlore.dev>
References: <103902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103902#issuecomment-755089867
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it should look like this (with the SuccessExitStatus line
> dropped):
>
>     ${pkgs.spamassassin}/bin/sa-update --verbose --gpghomedir=%S/spamassassin/sa-update-keys/ || [[ $? -eq 1 ]]
>     ${pkgs.spamassassin}/bin/sa-compile
>
> I think that's easier to read, too, because every step either returns
> non-zero and exits, or returns 0 and carries on.  There's no need to
> follow conditionals or think about different non-zero exit codes, except
> where required to indicate that a 1 is also acceptable.

Sorry, just realised I made an error of my own here, which was not
differentiating between the sa-update exit codes, so my suggestion
wouldn't work.

So I think your script is fine, but we should drop the SuccessExitStatus
line.  What do you think?
