From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx-sso: add environmentfile config load
Date: Sun, 12 Jun 2022 13:33:07 +0000
Message-ID: <98001.c1153169389@nixpkgs.nixlore.dev>
In-Reply-To: <98001@nixpkgs.nixlore.dev>
References: <98001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98001#issuecomment-1153169389
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The contents of `Environment` and `EnvironmentFile` are [exposed via `dbus`](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#Environment=), so `EnvironmentFile` is not safe to use for secrets. NixOS has taken the pragmatic stance that exposed via `dbus` is less terrible than exposed via `/nix/store` because we didn't have [LoadCredential](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#LoadCredential=ID:PATH).

NixOS `22.05` is out and `systemd` has had `LoadCredential` for a while now. I wonder if it is time to revisit our code and bring things up to an acceptable security standard?
