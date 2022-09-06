From: "hab25" <hab25@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: below
Date: Tue, 06 Sep 2022 12:48:11 +0000
Message-ID: <189498.c1238104684@nixpkgs.nixlore.dev>
In-Reply-To: <189498@nixpkgs.nixlore.dev>
References: <189498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189498#issuecomment-1238104684
X-GitHub-Login: hab25
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dit7ya sorry for the delay. I'm on Pop_OS! 22.04 (nix 2.9.1).

- `sudo below live` seems to work.
- `sudo below record` works but output warnings/errors on startup:
    ```
    Sep 06 11:42:57.143 DEBG Starting up!
    Sep 06 11:43:02.143 ERRO System error, errno: 4007 
    Sep 06 11:43:07.143 WARN bpf error channel disconnected
    ```
  Not sure what the error is about. Probably worth investigating.
  The warning indicates https://github.com/facebookincubator/below/issues/8122 and so it's likely not nix-related.

- `sudo below replay`, `sudo below dump` seem to work as expected

After running all of these commands:
- `journalctl | grep below` does not show any `below` errors.
- `cat /var/log/below/error_root.log` shows only instances of the above error and warning
