From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remote-exec: init at 1.13.2
Date: Fri, 23 Jun 2023 20:36:07 +0000
Message-ID: <221907.c1604919988@nixpkgs.nixlore.dev>
In-Reply-To: <221907@nixpkgs.nixlore.dev>
References: <221907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221907#issuecomment-1604919988
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the x86_64-darwin test seems to fail to react to a inotify file event, while aarch64-darwin produces an event when there should be none.

The offending function `execute_on_file_change` uses the `watchdog` library, where this this specific functionality has been marked bad on darwin in [watchdog/default.nix](https://github.com/NixOS/nixpkgs/blob/ecb441f22067ba1d6312f4932a7c64efa8d19a7b/pkgs/development/python-modules/watchdog/default.nix#L95-L96).
That comments has since been removed on unstable, but that test remains disabled on darwin.

@ofborg build remote-exec
