From: "davidwilemski" <davidwilemski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] csv-diff: init at 1.1
Date: Tue, 11 Jan 2022 02:59:31 +0000
Message-ID: <154099.c1009554753@nixpkgs.nixlore.dev>
In-Reply-To: <154099@nixpkgs.nixlore.dev>
References: <154099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154099#issuecomment-1009554753
X-GitHub-Login: davidwilemski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was testing building this on a nixos install (as I'd originally only tested on macOS). I encountered problems building: 

- Missing `setuptools-scm` on `dictdiffer`. Adding this as an input seems to have resolve that problem. 
- Issues with pip satisfying the `pytest-runner` requirement that both projects had in `setup_requires`, even if I added it as a check input. Adding the patch lines to remove `pytest-runner` from both projects' setup.py resolved that, even if that feels a bit worse. My understanding is that package was used to integrate `setup.py test` with `pytest` and that is a deprecated approach and shouldn't impact a nix build if we use the pytest check hook anyhow.

This now builds for me on both macOS and NixOS, and I've re-verified basic functioning of the csv-diff binary.
