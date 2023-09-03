From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.perlnavigator: init at 0.6.0
Date: Sun, 03 Sep 2023 00:29:45 +0000
Message-ID: <252821.c1703972737@nixpkgs.nixlore.dev>
In-Reply-To: <252821@nixpkgs.nixlore.dev>
References: <252821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252821#issuecomment-1703972737
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I'm trying to use buildNpmPackage:
```
{ lib, buildNpmPackage, fetchFromGitHub }:

buildNpmPackage rec {
  pname = "perlnavigator";
  version = "0.6.0";

  src = fetchFromGitHub {
    owner = "bscan";
    repo = "PerlNavigator";
    rev = "v${version}";
    hash = "sha256-RMxM8g3ZdSt1B8WgwmcQgjpPZOCrVYYkhOt610SgbIw=";
  };

  npmDepsHash = "sha256-nEinmgrbbFC+nkfTwu9djiUS+tj0VM4WKl2oqKpcGtM=";

  dontNpmBuild = true;

  env = {
    PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD = 1;
  };
}
```

From there, I get this:
```
npm ERR! code 1
npm ERR! path /build/source
npm ERR! command failed
npm ERR! command sh -c npm run-script install-client && npm run-script install-server && npm run-script install-browser
npm ERR! > perlnavigator@0.6.0 install-client
npm ERR! > cd client && npm install
npm ERR! npm ERR! code ENOTCACHED
npm ERR! npm ERR! request to https://registry.npmjs.org/wrappy/-/wrappy-1.0.2.tgz failed: cache mode is 'only-if-cached' but no cached response is available.
npm ERR!
npm ERR! npm ERR! Log files were not written due to an error writing to the directory: /nix/store/67jrd7g3psrarpiqm772axirk25dv865-perlnavigator-0.6.0-npm-deps/_logs
npm ERR! npm ERR! You can rerun the command with `--loglevel=verbose` to see the logs in your terminal

npm ERR! Log files were not written due to an error writing to the directory: /nix/store/67jrd7g3psrarpiqm772axirk25dv865-perlnavigator-0.6.0-npm-deps/_logs
npm ERR! You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
```

I really have no clue of what can be done so on, not even with the [documentation](https://nixos.org/manual/nixpkgs/stable/#javascript-tool-specific).

UPDATE: I have found [this](https://github.com/nix-community/npmlock2nix/issues/45#issuecomment-1054923748) and some comments later, so what I would say is that if there is no way to solve the issue I am having with buildNpmPackage, I wouldn't see any reason for changing this for the time being (unless a solution can be found and the migration can be done).
