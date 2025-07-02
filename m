From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: can't get machine FQDN when resolved is enabled
Date: Wed, 02 Jul 2025 09:58:01 +0000
Message-ID: <132646.c3027232080@nixpkgs.nixlore.dev>
In-Reply-To: <132646@nixpkgs.nixlore.dev>
References: <132646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132646#issuecomment-3027232080
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking at how Fedora and Debian handle this, we should provide an option to specify the public v6 and/or v4 of the host, if it has one. This information should then be used to replace the 127.0.0.2 entry.

The issue I ran into was that a service the isn't listening on `::` or `0.0.0.0` doesn't responses to request for 127.0.0.2, this is quite unintuitive.
