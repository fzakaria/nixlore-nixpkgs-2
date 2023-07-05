From: "thecodrr" <thecodrr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notesnook: init at 2.5.7
Date: Wed, 05 Jul 2023 15:41:24 +0000
Message-ID: <209203.c1622025052@nixpkgs.nixlore.dev>
In-Reply-To: <209203@nixpkgs.nixlore.dev>
References: <209203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209203#issuecomment-1622025052
X-GitHub-Login: thecodrr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@j0lol 

I took a look at the repo you linked:

```sh
    # deal with lerna workspace packages without lerna
    sed -i package.json \
      -e 's|"@notesnook/desktop":\s*"\*"|"@notesnook/desktop": "file:desktop"|' \
      -e 's|"@notesnook/web-clipper":\s*"\*"|"@notesnook/web-clipper": "file:../../packages/clipper"|' \
      -e 's|"@notesnook/\([^"]*\)":\s*"\*"|"@notesnook/\1": "file:../../packages/\1"|'
    HOME=$TMPDIR ${lib.getBin buildPackages.nodejs}/bin/npm install --package-lock-only --ignore-scripts

    # avoid npx call and use command from native build input
    substituteInPlace ../../packages/editor/package.json --replace 'npx patch-package' 'patch-package'

    # no git hash in build dir so inject one
    substituteInPlace .env-cmdrc.js --replace 'execSync("git rev-parse --short HEAD").toString().trim()' 'process.env.REACT_APP_GIT_HASH'
```
I am not sure why you are doing it this way. Is there a problem with using npx/lerna in nix? Also since this is a monorepo, the packages are heavily interlinked so you'd have to do the above substitution in many places in order for this to work.
