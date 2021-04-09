From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] watson: 1.10.0 -> 2.0.0
Date: Fri, 09 Apr 2021 12:05:29 +0000
Message-ID: <116831.rc610572933@nixpkgs.nixlore.dev>
In-Reply-To: <116831.rc609582203@nixpkgs.nixlore.dev>
References: <116831@nixpkgs.nixlore.dev> <116831.rc609582203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116831#discussion_r610572933
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arrow/1.nix b/pkgs/development/python-modules/arrow/1.nix
> @@ -0,0 +1,41 @@
> [...]
> +    pytestcov
> +    pytest-mock
> +    pytz
> +    simplejson
> +    sphinx
> +  ];
> +
> +  # ParserError: Could not parse timezone expression "America/Nuuk"

I mostly copied the "version one" variant from the `default.nix`, which holds an older "version zero" release. By doing so, I also included this exception to the tests.

Now I tried to trace back the error. It seems like within the sandbox, where the test is executed, the `/etc/zoneinfo` symlink is missing; which makes sense. However, `arrow` does not directly queries any tzdata or zoneinfo, but uses the `dateutil` module, which does so. Thus, I would prefer to not touching the internal calling and just keep this one test disabled.
