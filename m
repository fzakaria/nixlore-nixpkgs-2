From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Requiring `hostname` to be a single domain label is fairly heavy handed for some networks
Date: Tue, 01 Dec 2020 16:07:51 +0000
Message-ID: <94011.c736650907@nixpkgs.nixlore.dev>
In-Reply-To: <94011@nixpkgs.nixlore.dev>
References: <94011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94011#issuecomment-736650907
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also note NixOS/systemd properly picks up hostnames (including dots in the hostname) if `networking.hostName` is set to an empty string.

This should be accomplishable by setting `systemd.hostname=` in the kernel cmdline or by receiving a hostname from DHCP (if networkd is enable, due to `UseHostname=` defaulting to true).

This also should work with packet nodes.
