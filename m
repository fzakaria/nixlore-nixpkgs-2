From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libvirtd: rename libvirtd group to libvirt
Date: Fri, 18 Jun 2021 19:50:51 +0000
Message-ID: <127364.r687691394@nixpkgs.nixlore.dev>
In-Reply-To: <127364@nixpkgs.nixlore.dev>
References: <127364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127364#pullrequestreview-687691394
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Target master, staging branches are for things that cause mass-rebuilds. (Make sure your branch is based off master too before you change base to prevent a mass-ping of all code-owners.)

Stable branches should only receive backports or release-specific patches. A change like this shouldn't be backported though as it's a (very) breaking one.

There needs to be a release note in 21.11 and an eval-time deprecation warning and/or automatic translation for the `libvirtd` group. Else this is going to cause a ton of confusion and unnecessary pain.

I would personally like to see auto-translation as many users (myself included) use the same config for stable and unstable and would each have to implement such translation.

Maybe add a deprecation warning once 21.05 goes EOL this fall. (Not before that though, wouldn't want to annoy users with it this until there's no reason left to keep the old name.)
