From: "bertof" <bertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nfd: init at 0.7.1
Date: Fri, 19 Nov 2021 00:47:56 +0000
Message-ID: <144010.c973600810@nixpkgs.nixlore.dev>
In-Reply-To: <144010@nixpkgs.nixlore.dev>
References: <144010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144010#issuecomment-973600810
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to configure it so that the default config file location is `/etc/ndn/nfd.conf`?
> Edit, I think you can do this by configuring with `--sysconfdir=/etc`

I checked and i can change the output directory of both binaries and configuration files to be inline with nix defaults by setting the `PREFIX` variable to `$out` through a `preConfigure` hook.

The authors, though, expect the user to configure the server manually first [copying the sample configuration](https://github.com/named-data/NFD/blob/master/docs/INSTALL.rst#general) as a starting point.

This is because in the default configuration [all security measures are disabled](https://github.com/named-data/NFD/blob/master/docs/INSTALL.rst#nfd-security) (for ease of test I suppose).

So in general you would always start it with `sudo nfd -c <path to custom configuration>`.
I agree that the error handling is quite rough and possibly misleading but it's apparently the intended behaviour.

I'm going to update the derivation with the custom `PREFIX` as per above.
