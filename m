From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2023-4863 (libwebp heap buffer overflow) tracking
Date: Tue, 19 Sep 2023 00:32:23 +0000
Message-ID: <254798.c1724662011@nixpkgs.nixlore.dev>
In-Reply-To: <254798@nixpkgs.nixlore.dev>
References: <254798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254798#issuecomment-1724662011
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Godot (godot3, godot_4, godot3-headless, godot3-server, godot3-export-templates): upstream has merged https://github.com/godotengine/godot/pull/81663 which I think is getting backported to the 3.x branch. But it also appears that, at least for 4.x, libwebp can be unvendored: https://github.com/godotengine/godot/blob/e3e2528ba7f6e85ac167d687dd6312b35f558591/SConstruct#L241

I think that's what we should be doing while waiting for new releases, and this is likely true of many other dependencies that can be unvendored via the same mechanism. cc maintainers: @Twey @shiryel @Rotaerk (please cc me on any fix PR and make sure to backport to 23.05).
