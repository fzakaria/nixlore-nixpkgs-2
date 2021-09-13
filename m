From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-debug-toolbar: init at 3.2.2
Date: Mon, 13 Sep 2021 19:43:43 +0000
Message-ID: <137662.c918518661@nixpkgs.nixlore.dev>
In-Reply-To: <137662@nixpkgs.nixlore.dev>
References: <137662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137662#issuecomment-918518661
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Point still stands - upstream seem to invoke their tests like:

```
DJANGO_SETTINGS_MODULE=tests.settings \
		python -m django test $${TEST_ARGS:-tests}
```

as in https://github.com/jazzband/django-debug-toolbar/blob/d779328b19ef9c7835be1c80acedca752a67f3e8/Makefile#L32

You'll probably also want to set environment variables

```
    DB_BACKEND = sqlite3
    DB_NAME = ":memory:"
```

as in https://github.com/jazzband/django-debug-toolbar/blob/d779328b19ef9c7835be1c80acedca752a67f3e8/tox.ini#L61
