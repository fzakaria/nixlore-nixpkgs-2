From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octoprint: freeze deps and fix build
Date: Tue, 28 Jul 2020 14:07:37 +0000
Message-ID: <91417.c665061758@nixpkgs.nixlore.dev>
In-Reply-To: <91417@nixpkgs.nixlore.dev>
References: <91417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91417#issuecomment-665061758
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `trytond` as a propagated build input causes everything that depends on `sentry-sdk` to acquire a transitive dependency on `simplejson` though `trytond`. The presence of `simplejson` [then causes `requests` to be have differently](https://github.com/psf/requests/blob/2d39c0db054e158767ab4a755476844fe40787e7/requests/compat.py#L28-L31).

Is it possible to make the `trytond` dependency optional? As far as I understand, Sentry has special support for it if you happen to use Tryton, but if you don’t, Sentry should work fine without.

**Edit**: Just moving it from `propagatedBuildInputs` to `checkInputs` works, I’ll open a PR for that.

**Edit 2**: https://github.com/NixOS/nixpkgs/pull/94082
