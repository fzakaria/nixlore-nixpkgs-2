From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin: fix permissions on state directory
Date: Wed, 01 Jun 2022 15:19:13 +0000
Message-ID: <175729.c1143746258@nixpkgs.nixlore.dev>
In-Reply-To: <175729@nixpkgs.nixlore.dev>
References: <175729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175729#issuecomment-1143746258
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feel free to bring this issue upstream. This CVE was requested for the downstream issue here. 

When I tested Jellyfins Linux setup the `authentication.db` was below a directory with `0700` permissions, which may be a random stroke of luck or not. Their systemd unit does not manage the `StateDirectory`, so there's more work involved into upstreaming these changes.
