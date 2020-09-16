From: "adamlwgriffiths" <adamlwgriffiths@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: init at 3.5.0
Date: Wed, 16 Sep 2020 06:43:19 +0000
Message-ID: <98030.c693207569@nixpkgs.nixlore.dev>
In-Reply-To: <98030@nixpkgs.nixlore.dev>
References: <98030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98030#issuecomment-693207569
X-GitHub-Login: adamlwgriffiths
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason the lib paths that are being search don't include alsa. I'm not sure why because the other dependencies (glu, etc) are there.

If I add
```
LD_LIBRARY_PATH="${alsaLib}/lib";
```
to the definition, then audio plays - at least in the nix-shell used to build the library. But I have a feeling that's not the correct solution here.
