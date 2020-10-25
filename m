From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] home-assistant: pythonPackages.zigpy-znp: init at 0.2.2; pythonPackages.zigpy: 0.22.2 -> 0.26.0; pythonPackages.zigpy-cc: 0.5.1 -> 0.5.2; pythonPackages.zigpy-xbee: 0.12.1 -> 0.13.0; pythonPackages.zigpy-zigate: 0.6.1 -> 0.6.2
Date: Sun, 25 Oct 2020 12:25:35 +0000
Message-ID: <101557.r516353760@nixpkgs.nixlore.dev>
In-Reply-To: <101557@nixpkgs.nixlore.dev>
References: <101557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101557#pullrequestreview-516353760
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I kinda expected tests to be present in all those packages and didn't verify that before, since `checkInputs` were given and the build passed. But all of these packages show 

```
----------------------------------------------------------------------
Ran 0 tests in 0.000s
```

and they also don't have a `pythonImportsCheck` set up, which is so helpful, since python code can break so easily at runtime. So my recommendation is:

1. Try to get tests working
2. If they are not packaged in PyPi fetch from Git instead
3. If there are no tests or they don't work at all, set `doCheck = false;`
4. Set up `pythonImportsCheck` instead
