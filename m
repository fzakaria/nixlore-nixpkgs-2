From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS broke for most programs after recent update on the nixos-unstable channel
Date: Thu, 24 Dec 2020 15:22:06 +0000
Message-ID: <107537.c750909820@nixpkgs.nixlore.dev>
In-Reply-To: <107537@nixpkgs.nixlore.dev>
References: <107537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107537#issuecomment-750909820
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Programs which are broken are using the libc calls to resolve the hostname, looks like the nss `resolve` module from systemd-resolved can't resolve the hostname either. This looks to be some kind of failure within systemd-resolved, since systemd-resolve on the CLI fails with `Operation not permitted`. We should also open an upstream bug unless we find some evidence that this is caused by NixOS.
