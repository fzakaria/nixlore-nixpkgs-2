From: "critbase" <critbase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam/fhsenv: reorder and fix VK_ICD_FILENAMES
Date: Thu, 10 Jun 2021 16:23:32 +0000
Message-ID: <126435.c858763997@nixpkgs.nixlore.dev>
In-Reply-To: <126435@nixpkgs.nixlore.dev>
References: <126435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126435#issuecomment-858763997
X-GitHub-Login: critbase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that's true. Maybe it's possible to conditionally set VK_ICD_FILENAMES depending on the contents of `config.services.xserver.videoDrivers`?

I'm not sure why VK_ICD_FILENAMES is necessary, but I'm assuming it's for the pressure-vessel fixes, in which case I don't want to mess with it too much.

EDIT:
Also, I moved the config specifically regarding nvidia packages to the `config.programs.steam` module; with this change, using steam from something like a `nix-shell` will work as it has before, but if a user strays from the default linux kernel/nvidia package (like me), they should use the steam module, as this will properly configure VK_ICD_FILENAMES.
Maybe it's also worth moving the amdvlk stuff to the module, and as mentioned, conditionally setting VK_ICD_FILENAMES depending on whether nvidia/amdvlk is present.
