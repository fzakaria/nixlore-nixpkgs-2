From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beamerpresenter embeds store paths in ~/.config and fails when they are gc-ed
Date: Mon, 03 Oct 2022 00:25:35 +0000
Message-ID: <194116.c1264776081@nixpkgs.nixlore.dev>
In-Reply-To: <194116@nixpkgs.nixlore.dev>
References: <194116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194116#issuecomment-1264776081
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stiglers-eponym: is there a way to avoid the default paths from being
written in ~/.config/beamerpresenter/beamerpresenter.conf?

It seems that the config keys "gui%20config", "manual", and
"rendering%20command" refer to Nix store paths corresponding to the
first version of BeamerPresenter which ran on a system. The
configuration file keeps pointing to the old package after an upgrade,
which is problematic when the old paths get garbage-collected.
