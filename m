From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire-media-service Systemd service not working properly
Date: Thu, 11 Nov 2021 23:26:48 +0000
Message-ID: <145556.c966697235@nixpkgs.nixlore.dev>
In-Reply-To: <145556@nixpkgs.nixlore.dev>
References: <145556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145556#issuecomment-966697235
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I deleted the symlinks but they weren't being recreated. I commented out the whole PipeWire part of my configuration but to no avail. In the end I manually ran `systemctl --user enable pipewire-media-session` and now it's running and I have sound. Not quite sure if this is some kind of intereference between the older Nixpkgs commit I was using first and what the newer Nixpkgs commit now wants to do, with regards to putting systemd services in the user folder.

I'll close this issue since I also had a crash during an update after which I nuked `/nix/var/nix/profiles/per-user/tifa/` so maybe this severed the connection between the symlinks and the Nix store and as such the files were just left in place.

Why I'm unable to convince Nix to recreate the symlinks even through repeated uncommenting and commenting I don't know.
