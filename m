From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add service to propagate status of activationScripts
Date: Thu, 26 Nov 2026 09:21:31 +0000
Message-ID: <208942.c7187846368@nixpkgs.nixlore.dev>
In-Reply-To: <208942@nixpkgs.nixlore.dev>
References: <208942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208942#issuecomment-7187846368
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Guard the unit with `!config.system.nixos-init.enable`: with bashless init it stays enabled, but nothing writes the status file.
- x86_64-linux VM: on master a failing activation snippet leaves no failed unit; with this rebased, `systemctl --failed` shows it until a successful switch.
