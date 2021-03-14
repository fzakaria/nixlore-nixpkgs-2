From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: stop reading from /etc/systemd-mutable
Date: Sun, 14 Mar 2021 14:18:06 +0000
Message-ID: <112891.c798915624@nixpkgs.nixlore.dev>
In-Reply-To: <112891@nixpkgs.nixlore.dev>
References: <112891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112891#issuecomment-798915624
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I took me a while to respond, but recently I just ran locally some tests.

For me it seems to work fine for my use cases. I followed your instructions and it worked for me. The only thing I did different is configuring `SYSTEMD_UNIT_PATH` to read from `/etc/systemd-mutable/system` instead of `/cust`

Dysnomia as well as the Nix process management framework, basically do the following to deploy a systemd unit:

* Put units file in a mutable directory, e.g. `/etc/systemd-mutable/system`
* Reload the systemd daemon with: `systemctl daemon-reload` (this is strictly not always required, but you'll see warnings)
* Then start all the units with: `systemctl start`

I have never really used `daemon-reexec` much. I don't know if it used to work with the patch enabled, I can't really tell. My gut feeling says, that the behaviour with the patch and the `SYSTEMD_UNIT_PATH` is exactly the same.

Anyway, I think we can move a PRt forward that uses the `SYSTEMD_UNIT_PATH` functionality.

@aanderse To make a patch like this work, it would be nice if we can use a NixOS configuration property that allows you to set multiple paths (as a list) that automatically get translated to a `SYSTEMD_UNIT_PATH` environment variable. Then each application that requires mutable systemd units can have its own directory.

The default value of this property should probably be `null`. Null causes this environment variable to ignored. Then the default behaviour in NixOS is to have only immutable systemd configuration directories.
