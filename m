From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] boot.initrd.secrets fixes
Date: Thu, 19 Jan 2023 10:45:18 +0000
Message-ID: <210812.c1396772228@nixpkgs.nixlore.dev>
In-Reply-To: <210812@nixpkgs.nixlore.dev>
References: <210812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210812#issuecomment-1396772228
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused by this failure. Why is append-initrd-secrets seeing a path that starts with `/mnt` in the booted system?

EDIT: I think I see. When constructing the boot menu we have to process the old generation in addition to the new one, and appending its secrets using *its* append-initrd-secrets fails because it refers to the old path.

It's unclear to me why we need to re-invoke append-initrd-secrets for old generations though.
