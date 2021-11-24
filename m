From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission: package should not set permissions
Date: Wed, 24 Nov 2021 19:49:30 +0000
Message-ID: <147239.c978174528@nixpkgs.nixlore.dev>
In-Reply-To: <147239@nixpkgs.nixlore.dev>
References: <147239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147239#issuecomment-978174528
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@monokrome thank you very much for providing this use case. Much like we (usually) conditionally provision system users and groups for NixOS modules, we need to conditionally provision data and state directories so that workflows like the one you mentioned here aren't excluded.

@ju1m my suggestion is that we only run `system.activationScripts.transmission-daemon` conditional on `cfg.home == "/var/lib/transmission"`, adding something like the following to the `description` of `home`:

> If left as the default value this directory will automatically be created on system activation, otherwise the sysadmin is responsible for ensuring the directory exists with appropriate ownership and permissions.

@ju1m - what do you think?
@monokrome - would that work for you?
