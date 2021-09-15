From: "lightdiscord" <lightdiscord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam doesn't detect Xbox controllers when already running
Date: Wed, 15 Sep 2021 13:47:37 +0000
Message-ID: <101281.c920034534@nixpkgs.nixlore.dev>
In-Reply-To: <101281@nixpkgs.nixlore.dev>
References: <101281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101281#issuecomment-920034534
X-GitHub-Login: lightdiscord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be related to linux user_namespaces which to my understanding remaps the id of the sender of udev events (from 0 to a big number) leading udev to ignore these messages if it's not zero.

Running `udevadm -d monitor` directly on my system and under `steam-run` (running as root and as a normal user) led me to believe this ([here is the output of each command where under steam-run as normal user each event is ignored](https://github.com/NixOS/nixpkgs/files/7170530/outputs.txt)).

This issue may need to be fixed with bubblewrap, I don't think something can be done here.
Unfortunately I don't have a solution :sweat_smile: 

PS : I don't know if fixing this issue will make everything work, ~~I'll try to do a minimal program to see if controller hot-plug works under a steam-run run as root which don't ignore udev messages~~ [here's a program that confirms this could be related](https://gist.github.com/lightdiscord/6c004a106a0a2fc9751ec28208d8fa5c).
