From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python39Packages.sentry-sdk` build failure on x86_64-linux as of `891d0226`
Date: Tue, 19 Apr 2022 08:47:30 +0000
Message-ID: <169130.c1102317462@nixpkgs.nixlore.dev>
In-Reply-To: <169130@nixpkgs.nixlore.dev>
References: <169130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169130#issuecomment-1102317462
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further investigation:

When I apply the following two changes:
- downgrade `flask` to `2.0.3`
- downgrade `werkzeug` to `2.0.3` 

sentry-sdk builds without issues.

How should we go about this?
- Just disabling the tests could lead to malfunction of the sentry-sdk package (because they did correctly detected a regression in the `werkzeug` SDK).
- Downgrading both packages 
- Adding an override in `sentry-sdk` for those two packages could lead to potential breakages due to dual imports of two different `werkzeug` or `flask` imports in packages, which import sentry-sdk and one of the two packages.

Obviously it would be awesome if upstream update their end of the SDK of werkzeug. This could take some time and sentry-sdk is needed by other packages.
