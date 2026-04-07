From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add support for RFC108 imperative containers
Date: Tue, 07 Apr 2026 04:42:37 +0000
Message-ID: <216025.c4196500801@nixpkgs.nixlore.dev>
In-Reply-To: <216025@nixpkgs.nixlore.dev>
References: <216025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216025#issuecomment-4196500801
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, it has been done. It wasn't zero changes to STC... because I found a bug. None of the changes are _technically_ specific to RFC108 either - they just so happen to be necessary to make it work.
> 
> All my commit descriptions go into detail on what has been done here. Looking forward to the reviews 😄

I think the main issue I see with the changes introduced in this PR is actually a surfacing of an issue with how NixOS manages systemd units. Systemd intends for distros to have three places that units can be managed:
1. a read-only place managed by the vendor/manufacturer of the system
2. a read-write place managed by the end-user
3. a read-write, ephemeral place managed by software at runtime

NixOS has the latter two, but lacks the first one (traditionally located at /usr/lib) outside of the first-party units shipped with systemd itself (located in systemd's derivation output path). Because of that, switch-to-configuration and the etc builder for NixOS resorts to managing the units created at build time in /etc/, which ends up conflating the vendor managed units with the end-user managed units, and causes issues for use cases like this, where units are intentionally being managed outside of the NixOS configuration.
