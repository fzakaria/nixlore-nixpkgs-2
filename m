From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shells installed via Nix are not included in `/etc/shells`
Date: Thu, 24 Jun 2021 15:28:39 +0000
Message-ID: <127924.c867731987@nixpkgs.nixlore.dev>
In-Reply-To: <127924@nixpkgs.nixlore.dev>
References: <127924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127924#issuecomment-867731987
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess we should somehow make sure that if we set a shell for an user the corresponding programs.${shell}.enable is true also which seems like a better solution than just adding the package to systemPackages. However, this is probably not easy to solve in a clean fashion.

It makes sense to me: this is basically how support for special file systems is handled.

> Reading your reply I did just realize that I do have programs.fish.enable = true; set via home-manager, and not through the regular NixOS system configuration. Would that make any difference?

Yes, the NixOS module does a bunch of things like generating completions for all installed programs, generating a man-db cache for manual completion, sourcing the /etc/set-environment, etc. I don't think home-manager does all of this.
