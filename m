From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd user configuration broken after system update, makes session fail
Date: Fri, 26 Feb 2021 23:30:51 +0000
Message-ID: <114140.c786949025@nixpkgs.nixlore.dev>
In-Reply-To: <114140@nixpkgs.nixlore.dev>
References: <114140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114140#issuecomment-786949025
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you manually run `systemctl --user enable …`, it'll create a file in your homedir pointing to some location in the nix store, which will eventually get garbage collected. That's somewhat expected. The underlying problem is that there's currently no declarative concept of per-user-enabled units in nixpkgs (only for packages).

Related to https://github.com/NixOS/nixpkgs/issues/108643#issuecomment-756172827.
