From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ciso8601: 2.1.3 -> 2.2.0
Date: Sun, 15 Aug 2021 07:19:56 +0000
Message-ID: <133325.c899008170@nixpkgs.nixlore.dev>
In-Reply-To: <133325@nixpkgs.nixlore.dev>
References: <133325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133325#issuecomment-899008170
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

home-assistant is not happy about this:

```
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/s1691654/.cache/nixpkgs-review/pr-133325-1/build.nix
error: builder for '/nix/store/9y34iprirm9gg9b87ri14rh901x661nz-homeassistant-2021.8.6.drv' failed with exit code 1;
       last 10 log lines:
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./homeassistant-2021.8.6-py3-none-any.whl
       > Requirement already satisfied: astral==2.2 in /nix/store/sckklafrlhv4vj6k8xcwcc5v8ksly30v-python3.9-astral-2.2/lib/python3.9/site-packages (from homeassistant==2021.8.6) (2.2)
       > Requirement already satisfied: async-timeout==3.0.1 in /nix/store/yh54n2i71jfyknpic4fddpxyp6klra7b-python3.9-async-timeout-3.0.1/lib/python3.9/site-packages (from homeassistant==2021
.8.6) (3.0.1)
       > Requirement already satisfied: jinja2==3.0.1 in /nix/store/74bvl18wb5qqbg8qf6qwy8ffsvjlmva7-python3.9-Jinja2-3.0.1/lib/python3.9/site-packages (from homeassistant==2021.8.6) (3.0.1)
       > ERROR: Could not find a version that satisfies the requirement ciso8601==2.1.3 (from homeassistant) (from versions: none)
       > ERROR: No matching distribution found for ciso8601==2.1.3
       For full logs, run 'nix log /nix/store/9y34iprirm9gg9b87ri14rh901x661nz-homeassistant-2021.8.6.drv'.
error: 1 dependencies of derivation '/nix/store/3vnng7szwppm7izdg6zppsmabq862iyc-review-shell.drv' failed to build
```
