From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/security/acme: Issuing multiple certificates fails due to wrong file permissions
Date: Fri, 05 Jun 2020 15:01:54 +0000
Message-ID: <89502.c639550484@nixpkgs.nixlore.dev>
In-Reply-To: <89502@nixpkgs.nixlore.dev>
References: <89502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89502#issuecomment-639550484
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a great point! This is definitely something that we should address.

I guess an easy way to solve this is to only force an acme user, and allow any group to be used. It will require some testing but I believe Systemd user/group arguments are not dependent on each other such that the user doesn't need to be a member of the configured group.

This way no matter which cert service creates the account folder both will have access to it, and the certs can only be read by their respective group members, solving the problem you just explained.
