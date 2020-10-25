From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/acme: 20.03 -> 20.09 regression with opensmtpd
Date: Sun, 25 Oct 2020 12:52:26 +0000
Message-ID: <101389.c716143335@nixpkgs.nixlore.dev>
In-Reply-To: <101389@nixpkgs.nixlore.dev>
References: <101389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101389#issuecomment-716143335
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd also propose copying them to another directory for now, outside of the acme module.

Once systemd 247 has landed, this should probably be revisited. It [adds `LoadCredential`](https://github.com/systemd/systemd/blob/a0223c308e869b51e4142c82f365ceb17b086adb/NEWS#L320), which can be used to pass around credentials to processes without them having access to the bare files themselves.

Then, files [will be made readable by the process that runs the service](https://github.com/systemd/systemd/blob/a0223c308e869b51e4142c82f365ceb17b086adb/man/systemd.exec.xml#L2695):

> The data is accessible from the unit's processes via the file system, at a read-only
> location that (if possible and permitted) is backed by non-swappable memory. The data is only
> accessible to the user associated with the unit, via the
> <varname>User=</varname>/<varname>DynamicUser=</varname> settings (as well as the superuser). […]

This will probably be `root`, at least currently, as we run `opensmtpd.service` take care of changing to a less privileged user.

In the more long-term, it might be a good idea to go into discussions with upstream of running opensmtpd, as a less-privileged user, and provide the necessary capabilities to bind on low ports, like we do with `nginx`.
