From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxHeaders: 5.5 -> 5.9.8
Date: Fri, 13 Nov 2020 12:40:15 +0000
Message-ID: <103575.c726742805@nixpkgs.nixlore.dev>
In-Reply-To: <103575@nixpkgs.nixlore.dev>
References: <103575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103575#issuecomment-726742805
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this change is a good idea: updates to `linuxHeaders` cause mass-rebuilds and need to go to staging.

If we couple the `linuxHeaders` version to `linux_latest`, this means that all `linux_latest` updates need to go to staging as well.  This is bad because we often need to update `linux_latest` quickly for security patches.

My preference would be to bump `linuxHeaders` to `5.9` (or even `5.10rc3` if you want).  And please keep the `fetchurl` in `linuxHeaders` so that it does *not* depend on `linux_latest`.
