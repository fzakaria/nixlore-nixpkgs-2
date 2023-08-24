From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-agent: build and embed flow mode web ui
Date: Thu, 24 Aug 2023 17:25:06 +0000
Message-ID: <246853.c1692128777@nixpkgs.nixlore.dev>
In-Reply-To: <246853@nixpkgs.nixlore.dev>
References: <246853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246853#issuecomment-1692128777
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @emilylange with the recent version bumps, does this need to be rebased / the hash updated?

No, as the recent bumps did not touch the `yarn.lock`[^1].

[^1]: https://github.com/grafana/agent/compare/v0.35.2...v0.35.4

> Any way to ensure this doesn't forget to get updated during version bumps?

If there is a mismatch between the provided FOD yarn offline cache and the `yarn.lock` in `src`, the `yarn install` simply fails and thus the build itself fails.

To provide an example error log, I went back to d375babda185cf7a6eb41298cb9f23e522f30010 (`v0.30.2`) and `cherry-pick`ed this commit on top.

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/bjk429c1iiws7i9a4nqwk4rdakh0y0bx-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
~/source/web/ui ~/source
yarn config v1.22.19
success Set "yarn-offline-mirror" to "/nix/store/xbgc0i5hjp24jidqmg0bc2014b5dj828-offline".
Done in 0.02s.
yarn install v1.22.19
[1/4] Resolving packages...
[2/4] Fetching packages...
error Can't make a request in offline mode ("https://registry.yarnpkg.com/_fortawesome_fontawesome_svg_core___fontawesome_svg_core_6.1.2.tgz")
info Visit [0m1mhttps://yarnpkg.com/en/docs/cli/install for documentation about this command.
```

Meaning, a mismatch will be easy to catch -- both locally and by ofborg :)

@ofborg build grafana-agent

`nix-update`, however, does not support updating the `fetchYarnDeps` hash yet[^2].

[^2]: https://github.com/NixOS/nixpkgs/pull/140701
