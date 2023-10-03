From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] selenium: 4.12.0 -> 4.14.0
Date: Tue, 03 Oct 2023 16:10:57 +0000
Message-ID: <257728.c1745298312@nixpkgs.nixlore.dev>
In-Reply-To: <257728@nixpkgs.nixlore.dev>
References: <257728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257728#issuecomment-1745298312
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These changes leads to a chrome crash for me. With 4.8 atleast chrome was starting successfully, but hitting the linked bug.
```
File /nix/store/vz7incjb6l9234l2mr7ajbhysw1mvjdg-python3.10-selenium-4.13.0/lib/python3.10/site-packages/selenium/webdriver/remote/errorhandler.py:229, in ErrorHandler.check_response(self, response)
    227         alert_text = value["alert"].get("text")
    228     raise exception_class(message, screen, stacktrace, alert_text)  # type: ignore[call-arg]  # mypy is not smart enough here
--> 229 raise exception_class(message, screen, stacktrace)

SessionNotCreatedException: Message: session not created: Chrome failed to start: exited normally.
  (session not created: DevToolsActivePort file doesn't exist)
  (The process started from chrome location /home/sdh/.cache/selenium/chrome/linux64/117.0.5938.92/chrome is no longer running, so ChromeDriver is assuming that Chrome has crashed.)
```
