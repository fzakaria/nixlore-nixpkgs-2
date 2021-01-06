From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/spamassassin: Avoid network dependency on boot
Date: Wed, 06 Jan 2021 05:27:37 +0000
Message-ID: <103902.c755087852@nixpkgs.nixlore.dev>
In-Reply-To: <103902@nixpkgs.nixlore.dev>
References: <103902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103902#issuecomment-755087852
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Should we exit $rc at the end of that script?
>
> sa-compile is only called when rc=0 and then the script returns the
> exit code of that. That's probably unfortunate in case sa-compile
> fails and systemd treats this as acceptable per
> `SuccessExitStatus`. Maybe it'd make sense to run sa-compile in its
> own unit somehow. This all seems messy, but "exit $rc" would not
> help. :/

I don't understand, then.  As I see it, there are the desirable
outcomes:

    sa-update exits 0 -> success
    sa-update exits 1 -> sa-compile exits 0 -> success
    sa-update exits 1 -> sa-compile something else -> fail
    sa-update exits something else -> fail

But the code you have here does not get this right, in the case where
sa-update exits 1, and sa-compile fails with exit 1, because then the
script will exit 1, and systemd will interpret that to be a success.

I think it should look like this (with the SuccessExitStatus line
dropped):

    ${pkgs.spamassassin}/bin/sa-update --verbose --gpghomedir=%S/spamassassin/sa-update-keys/ || [[ $? -eq 1 ]]
    ${pkgs.spamassassin}/bin/sa-compile

I think that's easier to read, too, because every step either returns
non-zero and exits, or returns 0 and carries on.  There's no need to
follow conditionals or think about different non-zero exit codes, except
where required to indicate that a 1 is also acceptable.
