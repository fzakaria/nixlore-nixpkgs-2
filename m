From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab-runner module re-registers too often.
Date: Thu, 20 Oct 2022 09:09:39 +0000
Message-ID: <158284.c1285196773@nixpkgs.nixlore.dev>
In-Reply-To: <158284@nixpkgs.nixlore.dev>
References: <158284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158284#issuecomment-1285196773
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered this as well. It reregisters runners even on every service restart. I suspect it is due to https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/continuous-integration/gitlab-runner.nix#L525 as it seems to create a virtual home, and the script uses the previous configuration file to query for already registered runners as it seems. The result is simply new registration every time the service gets started.

Right now, I am simply using `configFile` with `(pkgs.formats.toml{}).generate` and registering runners manually.
