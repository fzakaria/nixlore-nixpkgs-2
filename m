From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaylink: manually activate dlm.service
Date: Mon, 21 Dec 2020 14:25:39 +0000
Message-ID: <107294.c749000029@nixpkgs.nixlore.dev>
In-Reply-To: <107294@nixpkgs.nixlore.dev>
References: <107294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107294#issuecomment-749000029
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The arch one might also work, but looking at the script itself, it really only starts dlm (and stops it later).

The udev rule in this PR simply pulls in/starts `dlm.service` when the first displaylink card is plugged in, without any scary shellscripts that could go wrong. It doesn't bother stopping the service when that was the last card in the system.

I saw a bunch of errors when executing our script (or theirs), and fear this is due to things like `grep` (and others) not being in `$PATH` - and patching it in nixpkgs would be a bit laborious.

IMHO, that udev rule oneliner is much cleaner, and we should  point the maintainer of the AUR package to it, too.
