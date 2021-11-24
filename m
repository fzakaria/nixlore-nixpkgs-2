From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission: package should not set permissions
Date: Wed, 24 Nov 2021 22:19:35 +0000
Message-ID: <147239.c978338962@nixpkgs.nixlore.dev>
In-Reply-To: <147239@nixpkgs.nixlore.dev>
References: <147239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147239#issuecomment-978338962
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That kind of problem with `downloadDirPermissions` [happened before](https://github.com/NixOS/nixpkgs/issues/100074#issuecomment-715659908).

I don't like this option which is deviating from the usual `StateDirectory=/StateDirectoryMode=` settings, I'm in favor of removing this option or at least make it nullable to set `system.activationScripts.transmission-daemon` if and only if `downloadDirPermissions != null`.

By default `/var/lib/transmission` is used, it is created because it's the `home` of the default `transmission.user` but I guess we should also add a `StateDirectory=["transmission"]` and `StateDirectoryMode="750"` which have some logic to change ownership/permissions:

> If the specified directories already exist and their owning user or group do not match the configured ones, all files and directories below the specified directories as well as the directories themselves will have their file ownership recursively changed to match what is configured. As an optimization, if the specified directories are already owned by the right user and group, files and directories below of them are left as-is, even if they do not match what is requested. The innermost specified directories will have their access mode adjusted to the what is specified in RuntimeDirectoryMode=, StateDirectoryMode=, CacheDirectoryMode=, LogsDirectoryMode= and ConfigurationDirectoryMode=
Source : https://www.freedesktop.org/software/systemd/man/systemd.exec.html
