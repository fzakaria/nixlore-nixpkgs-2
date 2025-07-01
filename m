From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: can't get machine FQDN when resolved is enabled
Date: Tue, 01 Jul 2025 11:25:13 +0000
Message-ID: <132646.c3023519960@nixpkgs.nixlore.dev>
In-Reply-To: <132646@nixpkgs.nixlore.dev>
References: <132646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132646#issuecomment-3023519960
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently facing this issue on one system where GitLab-pages wasn't able to contact the GitLab API as GitLab itself is also deployed on that same machine. The one thing that confuses me is that this issue didn't manifest until a few minutes to hours the system booted.

I was able to temporary fix this by running `resolvectl flush-caches` which removed the `127.0.0.2` response for the FQDN from the cache, but after some time this gets repopulated. A more permeant fix was achieved by specifying the public v6 and v4 as entries in the hosts files.

As this system is using 25.05 this affects our current release and isn't "contained" to unstable. Reverting #362132 would somewhat fix this, but only on systems with v6 enabled and the service listening on v6. We need to remove the 127.0.0.2 from the hosts file.
