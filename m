From: "brainrake" <brainrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alsa-lib and alsa-plugins: impurities by default
Date: Mon, 08 Jan 2024 19:11:50 +0000
Message-ID: <187308.c1881673590@nixpkgs.nixlore.dev>
In-Reply-To: <187308@nixpkgs.nixlore.dev>
References: <187308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187308#issuecomment-1881673590
X-GitHub-Login: brainrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How can this be fixed?
- Add a build hook to alsa-plugins to automatically wrap binaries with ALSA_PLUGIN_DIR. Hacky and prevents using system plugins.
- Patch alsa-lib to use build time plugin dir, with fallback to system dir. Increases closure size. Otherwise could work.

I'm also inclined to just leave it be until a better solution is found.
