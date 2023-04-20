From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pdm: fails to create virtualenv
Date: Thu, 20 Apr 2023 08:51:05 +0000
Message-ID: <225730.c1515960937@nixpkgs.nixlore.dev>
In-Reply-To: <225730@nixpkgs.nixlore.dev>
References: <225730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225730#issuecomment-1515960937
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also had this problem when I went back to `venv` from PEP582.

It seems to be related to #66366.
The `virtualenv` is included in the `propagatedBuildInputs` but not in the `site-packages` of the Python environment.

A possible workaround is to use `venv.backend = venv` in the configuration of pdm, or give it an argument like `pdm venv create -w venv`.
https://pdm.fming.dev/latest/reference/configuration/#available-configurations 

It would be easier for the package to patch the configuration to default to `venv` until the above issue is resolved.

cc @cpcloud @mweinelt @betaboon
