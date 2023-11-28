From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso-wayland: service start failure
Date: Tue, 28 Nov 2023 21:51:22 +0000
Message-ID: <249364.c1830808082@nixpkgs.nixlore.dev>
In-Reply-To: <249364@nixpkgs.nixlore.dev>
References: <249364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249364#issuecomment-1830808082
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package itself doesn't seem to be broken. Last time I tried to run espanso-wayland in Weston within Xorg. That seemed to work.
What seems to be broken is the systemd .service file, not the package itself.

It is possible to fail when `services.espanso.enable` and one of the Wayland compositors are enabled. Then the configuration will fail to build. Would that be a better approach?

(It would still be great if someone with a Wayland setup could look into the .service file/configuration 😅)
