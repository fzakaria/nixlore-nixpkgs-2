From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brscan5: 1.2.9-0 -> 1.3.0-0
Date: Sun, 26 Nov 2023 15:21:02 +0000
Message-ID: <254992.c1826811896@nixpkgs.nixlore.dev>
In-Reply-To: <254992@nixpkgs.nixlore.dev>
References: <254992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254992#issuecomment-1826811896
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll also note that setup of the brother scanner via brscan5 driver in NixOS is fairly hacky. We're doing some binary patching to look in /etc instead of the hardcoded /opt location (which won't exist on nixos).
https://github.com/NixOS/nixpkgs/blob/64f5298190b799ad6efed5e6b71c71d815005cdf/pkgs/applications/graphics/sane/backends/brscan5/default.nix#L52

I seem to remember checking your PR earlier to make sure this particular offset was the right location to be patched and to see if brother added any other hardcoded paths to the file that needed patching (running `strings -n 10 --radix=d opt/brother/scanner/brscan5/libsane-brother5.so.1.0.7` on the so file).
So I don't think there's any new weirdness that needs handling, but wanted to call it out for awareness in case I missed something.
