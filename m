From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium seems blurry since 81 -> 83 update
Date: Thu, 11 Jun 2020 09:40:21 +0000
Message-ID: <89512.c642535496@nixpkgs.nixlore.dev>
In-Reply-To: <89512@nixpkgs.nixlore.dev>
References: <89512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89512#issuecomment-642535496
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@8573 then I'm unfortunately out of ideas on what causes `window.devicePixelRatio != 1`. I guess as an alternative you could use your workaround with something like `chromium.override { commandLineArgs = --force-device-scale-factor=1 }` or put that setting in your Chromium configuration.

To resolve this properly you'd most likely have to take a look at the Chromium documentation (if this is documented there) or even the source code to find out how `window.devicePixelRatio` is set. But unfortunately that could take quite some time so I'm not sure if it's worth it for you.

> Does it count as a NixOS bug that Chromium gets such an irregular `devicePixelRatio`?

If it's caused by a mistake in the default NixOS configuration, our Nix expression for Chromium, or something like wrong/missing referenced due to not using the FHS I'd consider that a bug that we should fix.
