From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plausible: 1.4.4 -> 1.5.1
Date: Sun, 21 May 2023 21:05:16 +0000
Message-ID: <229201.c1556292205@nixpkgs.nixlore.dev>
In-Reply-To: <229201@nixpkgs.nixlore.dev>
References: <229201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229201#issuecomment-1556292205
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[v1.5.1 release notes](https://github.com/plausible/analytics/releases/tag/v1.5.1) mention:

> Admin user registration is now done through the UI instead of configuration variables. At first launch, users are presented with a registration page which will create the admin account. Admin account related configuration variables are ignored going forward. See below for details.

Which is on par with the failure pattern the test runs into:
```
machine: must succeed: curl -c /tmp/cookies localhost:8000/login | grep '_csrf_token' | sed -E 's,.*value="(.*)".*,\1,g'
machine # <html><body>You are being <a href="/register">redirected</a>.</body></html>  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
machine #                                  Dload  Upload   Total   Spent    Left  Speed
machine #   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0100    75  100    75    0     0   5926      0 --:--:-- --:--:-- --:--:--  6250
```
(getting redirected to `/register` -- the above-mentioned registration page)

The whole `services.plausible.adminUser` option should probably get removed, but breaking changes are still restricted.
And 23.05' branch-off is scheduled for tomorrow.

Alternatively, the nixos module could probably throw some `curl` commands together in an attempt to mock the old behavior. But that's quite hack-y and will break in the future again.

No idea how to proceed.
I'll try to ask a bit around.
