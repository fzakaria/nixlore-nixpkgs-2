From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS modules: Secrets provided in arguments are exposed to unprivileged users
Date: Tue, 25 Jan 2022 19:27:08 +0000
Message-ID: <156400.c1021532177@nixpkgs.nixlore.dev>
In-Reply-To: <156400@nixpkgs.nixlore.dev>
References: <156400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156400#issuecomment-1021532177
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nixinator yes, those are good points, and partially why I hesitated raising this. Still, most users run their systems without any hardening (hard to know what might be a good idea), and a lot of projects *are* sympathetic to this problem.

I'm more concerned that NixOS modules are lulling users into a false sense of security through the existence of `passwordFile` options, which are explicitly claimed not to make passwords world-readable *via the nix store*; It's easy to miss that this doesn't necessarily apply to everything. We're also actively breaking these protections for projects that do have them, like in the `gitea` case.

The latter should clearly be fixed, and the former probably warrants further discussion. At least this problem should be more common knowledge in the community than it currently appears to be.
