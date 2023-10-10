From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/synapse: doc: suggest LoadCredential before nixops/sops
Date: Tue, 10 Oct 2023 21:00:48 +0000
Message-ID: <260212.c1756249923@nixpkgs.nixlore.dev>
In-Reply-To: <260212@nixpkgs.nixlore.dev>
References: <260212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260212#issuecomment-1756249923
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually just tested that and the command is escaped, so that doesn't work -- systemd tries to run `--config-path "/\$CREDENTIALS_DIRECTORY/secretfile"` which.. isn't anywhere to be found.

In `ExecStart=` the env vars substitution is done by systemd (not bash), so it has to be written as: `/${CREDENTIALS_DIRECTORY}/secretfile`.
I've been bitten by this [before](https://github.com/systemd/systemd/issues/19604#issuecomment-897077122):

> Minor gotcha, `$CREDENTIALS_DIRECTORY` must indeed actually be used with `${}` (as in `${CREDENTIALS_DIRECTORY}/mycred` from the doc example) when part of a word, since contrary to bash, a `/` is not a separator for variable names.

This behavior is [mentionned in the `systemd.service` manual](https://www.freedesktop.org/software/systemd/man/systemd.service.html#Command%20lines):
> Basic environment variable substitution is supported. Use "${FOO}" as part of a word, or as a word of its own, on the command line, in which case it will be erased and replaced by the exact value of the environment variable (if any) including all whitespace it contains, always resulting in exactly a single argument. Use "$FOO" as a separate word on the command line, in which case it will be replaced by the value of the environment variable split at whitespace, resulting in zero or more arguments. For this type of expansion, quotes are respected when splitting into words, and afterwards removed.
