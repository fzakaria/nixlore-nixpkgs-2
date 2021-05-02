From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nsd: atomically create state directories with appropriate mode
Date: Sun, 02 May 2021 07:08:58 +0000
Message-ID: <121427.c830762738@nixpkgs.nixlore.dev>
In-Reply-To: <121427@nixpkgs.nixlore.dev>
References: <121427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121427#issuecomment-830762738
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll address your comments when I'll be in front of my desktop.

Note: I'm not using NSD anymore, I'm not the maintainer of this module and I don't think there was a vulnerability to start with here. I'm not willing to nitpick this to death. 

Feel free to push to this branch or create a subsequent PR if you want to clean this service further.

I don't think setting the permissions as part of `startPre` is the right approach for the record. If we really care about dnssec secrets being stolen, we should start using systemd's `StateDirectory` + `StateDirectoryMode` and harden the systemd service.
