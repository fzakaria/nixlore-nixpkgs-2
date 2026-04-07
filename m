From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add support for RFC108 imperative containers
Date: Tue, 07 Apr 2026 20:12:23 +0000
Message-ID: <216025.c4201904465@nixpkgs.nixlore.dev>
In-Reply-To: <216025@nixpkgs.nixlore.dev>
References: <216025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216025#issuecomment-4201904465
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> conflating the vendor managed units with the end-user managed units

To be honest, I don't view this as a problem specific to NixOS. For any systemd distro, you don't really want to edit the vendored unit files. The overrides files are a sufficient way to extend unit configuration if you want to, and otherwise declaring a unit in full affects the result on NixOS the same as it would on another distro. It's a matter of making the correct and conscious decision on how you would like to declare your unit.

Network units, on the other hand, are a total pain. You can't mix the vendor config with your own as they use wildcard match patterns. I had some fun working around that in the rest of the module in my other repo.
