From: "isobit" <isobit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: add option to configure monitors.xml
Date: Wed, 06 Jan 2021 22:54:18 +0000
Message-ID: <107850.c755765973@nixpkgs.nixlore.dev>
In-Reply-To: <107850@nixpkgs.nixlore.dev>
References: <107850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107850#issuecomment-755765973
X-GitHub-Login: isobit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the type from `lines` to `nullOr str` to use `null` as the zero value as well as avoid issues with concatenation merging since the option value is expected to be a full XML file. I'm a nixpkgs newbie so definitely let me know if there's a more appropriate type or pattern to use for something like this!

Tested and confirmed working using `nixos-rebuild test -I nixpkgs=<path to my nixpkgs checkout>`.

One other thing I wanted to note is that removing a definition for this option (after setting it and building at least once) won't have an effect until the system is restarted since the rebuild will only remove the tmpfile rule, which doesn't result in the config being unlinked until a fresh tmpfs is created on reboot. Open to suggestions if there's an approach that avoids this or if I should make a note of that behavior somehow.
