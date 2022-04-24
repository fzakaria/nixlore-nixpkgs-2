From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnucash needs dconf
Date: Sun, 24 Apr 2022 20:42:20 +0000
Message-ID: <168205.c1107914800@nixpkgs.nixlore.dev>
In-Reply-To: <168205@nixpkgs.nixlore.dev>
References: <168205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168205#issuecomment-1107914800
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix packages cannot set NixOS module options, so I don't know what could be done about this. Perhaps it's worth documenting this in the NixOS manual.

Hmm... I wonder if it would be possible to add assertions to packages which depend on NixOS services. Then, have `nixos-rebuild` check those assertions. That way, packages would have a way to signal their need for certain NixOS options. Personally, I'd rather get a NixOS build-time error for issues like this.
