From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos: added navidrome service
Date: Sat, 27 Jun 2020 22:53:48 +0000
Message-ID: <91366.c650644202@nixpkgs.nixlore.dev>
In-Reply-To: <91366@nixpkgs.nixlore.dev>
References: <91366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91366#issuecomment-650644202
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be a good idea to reuse the upstream's systemd [unit](https://github.com/deluan/navidrome)

@rnhmjoj I understand your idea and approve it, however at the moment the package is built downloading the compiled binary, so I can't copy the systemd config file from the repository.
Obviously I could download both the binary and the repository, but since I was thinking to rewrite to package derivation to build the binary from the sources (as you suggested in another issue) I think to delay this idea for the future.
Is this ok for you?



> Maybe you could create a `settings` option to represent the configuration file which could replace a few of the options you have included in this module. 

@aanderse So do you suggest to fold all the settings inside a single `settings` option? I agree on this, however with the actual derivation every options has a default value which reflects the default value specified in the navidrome documentation. This is hardcoded, maybe an empty default value would be better, so navidrome could choose the default one and this module derivation would not depend on the package version.


Moreover, I was thinking to update the navidrome package too, can I simply add a commit to this pull request or I need to create a new one?
