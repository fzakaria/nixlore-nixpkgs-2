From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: phosh: PIN unlock issue
Date: Tue, 18 May 2021 03:23:37 +0000
Message-ID: <123435.c842796640@nixpkgs.nixlore.dev>
In-Reply-To: <123435@nixpkgs.nixlore.dev>
References: <123435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123435#issuecomment-842796640
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, so the problem is that `/etc/pam.d/system-local-login` does not exist, so there are no requirements enforced? Or what does **our** pam file for phosh look like?

The better approach would likely be to add `phosh` here: 

https://github.com/NixOS/nixpkgs/blob/fc2e0709f03fe1d364a43ebc280ee509c3340217/nixos/modules/security/pam.nix#L883-L888
