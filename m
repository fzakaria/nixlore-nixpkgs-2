From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pleroma: wrap pleroma_ctl with RELEASE_COOKIE
Date: Thu, 17 Mar 2022 11:28:40 +0000
Message-ID: <164398.c1070814541@nixpkgs.nixlore.dev>
In-Reply-To: <164398@nixpkgs.nixlore.dev>
References: <164398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164398#issuecomment-1070814541
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS test is now working again. We were missing `hexdump` in the preStart closure, hence failing to generate the deployment cookie.

Our previous usage of the `RELEASE_COOKIE` env variable was buggy: we were setting the cookie to be the string `/var/lib/pleroma/.cookie` instead of the actual content of that file. Since it was not trying to read the actual file, the hexdump failure was not failing the startup since we were ot trying to read the actual file.

We now explicitly reference `pkgs.hexdump` and read from the actual cookie through the `pleroma` and `pleroma_ctl` wrappers.

@GrahamcOfBorg test pleroma
