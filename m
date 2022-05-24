From: "dsommers" <dsommers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn3: init at 13_beta
Date: Tue, 24 May 2022 15:06:48 +0000
Message-ID: <120352.c1136050772@nixpkgs.nixlore.dev>
In-Reply-To: <120352@nixpkgs.nixlore.dev>
References: <120352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120352#issuecomment-1136050772
X-GitHub-Login: dsommers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KFearsoff I suggest opening up a new issue in the OpenVPN 3 Linux project for improving the bash-completion, if anything needs to be done there to make it simpler.  I'm open to have a zsh and fish specific completion scripts there, as long as someone is willing to maintain them (or I can put them into a contrib/ folder)

My hunch is that the `--bash <($out/bin/kubectl completion bash)` step could be handled fairly simple by just providing the content of the `src/shell/bash-completion/openvpn3`.  But I'm not familiar enough with the .nix syntax to know for sure.

The main trick with `src/shell/bash-completion/openvpn3` and as well as the completion script for `openvpn3-admin` is that they invoke the `/usr/bin/openvpn3 shell-completion` command.  The `--help` mode gives an overview.  But basically the `--list-commands` just lists all the available "sub commands" in `openvpn3`.  The `--list-options` takes a "sub command" argument, and lists all the options/arguments this command takes.  Finally there is the `--arg-helper` which is used together with the `--list-options` argument.  The `--arg-helper` takes the full option *with* the leading dashes.  An example:

     $ openvpn3 shell-completion --list-options config-manage --arg-helper --config

This lists all available configuration profile names which can be used with `openvpn3 config-manage --config ....`

The bash-completion scripts just calls `openvpn3 shell-completion` in various ways to present the most reasonable option alternatives.  Now, the `--config`, `--grant` and `--revoke` options are a bit more special as the first one scans the directory for `.conf` and `.ovpn` files containing a few options typical for OpenVPN client configurations.

The `gen-openvpn2-completion.py` script generates the `openvpn2` bash-completion, as you noticed.  It uses a simple Python Jinja2 template to generate the script itself.  This generator script can be extended to support other shells as well.  This script builds on a `RetrieveShellCompletionData()` method in the `openvpn3.ConfigParser` Python class, which returns a Python dict of all options and possible values (with the same exception in regards to `--config` and files on the file system).  This should be reasonably easy to extend to support more native modes.

The reason for calling `openvpn3 shell-completion` each time is that it can extract data more easily which is stored inside the various D-Bus services.  And as the `openvpn3` and `openvpn3-admin` as well as the Python `openvpn3.ConfigParser` is extended, the completion scripts does normally not need to be updated at all.
