From: "therishidesai" <therishidesai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: add tryEmptyPassphrase option
Date: Wed, 08 Jun 2022 02:07:04 +0000
Message-ID: <176828.c1149370880@nixpkgs.nixlore.dev>
In-Reply-To: <176828@nixpkgs.nixlore.dev>
References: <176828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176828#issuecomment-1149370880
X-GitHub-Login: therishidesai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Main motivation for this change is to support the `crypttab` `try-empty-password` option and have a similar option for systems that don't use systemd and crypttab. Specifically, we want the feature described in the crypttab manpage:

```
Takes a boolean argument. If enabled, right before asking the user for a password it is first 
attempted to unlock the volume with an empty password. This is useful for systems that are 
initialized with an encrypted volume with only an empty password set, which shall be replaced 
with a suitable password during first boot, but after activation.
```
