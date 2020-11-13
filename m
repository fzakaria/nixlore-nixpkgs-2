From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME fails with JWS verification error
Date: Fri, 13 Nov 2020 16:57:39 +0000
Message-ID: <101445.c726876322@nixpkgs.nixlore.dev>
In-Reply-To: <101445@nixpkgs.nixlore.dev>
References: <101445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101445#issuecomment-726876322
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #102387 prevents renewal services to be run at the same time. I'm unsure as to how to test if it fixes the issue.

@symphorien FWIW I don't think that renewing more than one cert at a time is a factor in this bug.  I only had a single cert fail when upgrading to NixOS 20.09 and running the single systemd service by itself still failed.  It appears this will be fixed by #102862 

That said, linking all of the renewal services together would be nice so that if one fails the others won't be tried.  If you have 5 or more failures you basically lock yourself out of LE for an hour.
