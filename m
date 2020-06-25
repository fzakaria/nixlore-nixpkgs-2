From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octoprint: freeze deps and fix build
Date: Thu, 25 Jun 2020 10:56:56 +0000
Message-ID: <91417.c649467563@nixpkgs.nixlore.dev>
In-Reply-To: <91417@nixpkgs.nixlore.dev>
References: <91417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91417#issuecomment-649467563
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gebner Thanks for the fix to uvloop, I've rebased onto the latest master containing your changes.
I've also fixed the sentry-sdk and trytond dependencies.

The octoprint build still fails because of conflicting dependency versions, e.g.:
```
pythonCatchConflictsPhase
Found duplicated packages in closure for dependency 'Werkzeug':
  Werkzeug 0.16.1 (/nix/store/ljzw6hh28lvg5jiclwk697slarrjdlcf-python3.8-Werkzeug-0.16.1/lib/python3.8/site-packages)
  Werkzeug 1.0.1 (/nix/store/2yp5874nib71k55984nsac0hdpbbfh7d-python3.8-Werkzeug-1.0.1/lib/python3.8/site-packages)
```

I'm not sure how to override them correctly so that they are modified in the transient dependencies. @jonringer do you have an idea how to do that?
