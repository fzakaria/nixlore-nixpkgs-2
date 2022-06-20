From: "micaplush" <micaplush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTest: allow tests to customize partition layout
Date: Mon, 20 Jun 2022 20:05:11 +0000
Message-ID: <177963.c1160805963@nixpkgs.nixlore.dev>
In-Reply-To: <177963@nixpkgs.nixlore.dev>
References: <177963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177963#issuecomment-1160805963
X-GitHub-Login: micaplush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool, so does the following look like a plan to you:

  - Add an option called `virtualisation.useDefaultFilesystems` (default `true`)
  - If true, everything stays the way it is right now
  - Else, we omit the definition of the root filesystem and initrd options for formatting the disk with ext4
    - I guess the root filesystem is the only one we need to omit. Looks like everything else can already be changed in some other way.

Then users can just set `virtualisation.useDefaultFilesystems = false;` and define their own in `virtualisation.fileSystems` + initrd for setup.
