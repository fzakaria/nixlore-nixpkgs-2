From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] home-assistant: pythonPackages.zigpy-znp: init at 0.2.2; pythonPackages.zigpy: 0.22.2 -> 0.26.0; pythonPackages.zigpy-cc: 0.5.1 -> 0.5.2; pythonPackages.zigpy-xbee: 0.12.1 -> 0.13.0; pythonPackages.zigpy-zigate: 0.6.1 -> 0.6.2
Date: Mon, 26 Oct 2020 12:18:51 +0000
Message-ID: <101557.r516715229@nixpkgs.nixlore.dev>
In-Reply-To: <101557@nixpkgs.nixlore.dev>
References: <101557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101557#pullrequestreview-516715229
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks, the tests are all looking to be working! I have two remaining requests:

Using `pytestCheckHook` is advantageous if you are using `pytest`, since it allows you to declaratively manage the `checkPhase` with `disabledTests` and `pytestFlagsArray` in the future. You also don't have to specify the `checkPhase` that way.

Please replace `pytest` with `pytestCheckHook` everywhere and drop all `checkPhase`s that just call `pytest`.

Regarding the commit messages: These packages are python3 only, so their attribute prefix should rather be `python3Packages`.

```
❯ nix-build -A pythonPackages.zigpy
error: asynctest-0.13.0 not supported for interpreter python2.7
```
