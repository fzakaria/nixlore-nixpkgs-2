From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fancontrol: restart service after suspend
Date: Sat, 14 Jan 2023 12:33:16 +0000
Message-ID: <210417.c1382727747@nixpkgs.nixlore.dev>
In-Reply-To: <210417@nixpkgs.nixlore.dev>
References: <210417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210417#issuecomment-1382727747
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would this not be done better with a systemd-suspend hook, possible even added to the lm_sensors package with a patch?

@pennae , you're right. It would be better to implement it as a `systemd-suspend` hook. I've found some documentation on how to write the hook, but the only constraint I'm seeing is that I don't know where exactly to define the hook.

I've found in [NixOS Wiki](https://nixos.wiki/wiki/Power_Management) that there is an option called `powerManagement.resumeCommands` which seems to do exactly what we need.

@evils , @pennae , please re-review.
