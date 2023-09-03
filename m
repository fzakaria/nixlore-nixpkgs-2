From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvpn3: Add support for systemd-resolved
Date: Sun, 03 Sep 2023 16:47:22 +0000
Message-ID: <242371.c1704350785@nixpkgs.nixlore.dev>
In-Reply-To: <242371@nixpkgs.nixlore.dev>
References: <242371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242371#issuecomment-1704350785
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess we could run it as a ExecStartPre on NixOS? Actually, since it's a dbus service, it won't work... But maybe we can do some kind of a one-shot service that would create the config file. Just thinking out load here.

Yeah, that sounds possible, but I'm not sure it's super desirable either, as it wouldn't give us the option of later tweaking any of the defaults that it produces. I imagine that on other OS's, that `openvpn3-admin init-config` is invoked exactly once at package install time, and then humans are free to edit the files it produces after the fact. (I don't know what the story is around future upgrades).

> I'll investigate if it's a sane way to do it and also see if we actually need to add systemd to the package dependencies, and come back with the results!

Thanks! If it's helpful to know, I have been running locally with this patch since July, and it does seem to do what it's supposed to.
