From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Various buildNpmPackage fixes
Date: Thu, 10 Nov 2022 10:06:57 +0000
Message-ID: <200470.c1310048959@nixpkgs.nixlore.dev>
In-Reply-To: <200470@nixpkgs.nixlore.dev>
References: <200470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200470#issuecomment-1310048959
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running into that new check, even though `npmDeps` is set.

```
evcc-0.106.3-go-modules> unpacking sources
evcc-0.106.3-go-modules> unpacking source archive /nix/store/7kxszkq3jd6x1dwl1va6n8fvqppsack5-source
evcc-0.106.3-go-modules> source root is source
evcc-0.106.3-go-modules> patching sources
evcc-0.106.3-go-modules> Executing npmConfigHook
evcc-0.106.3-go-modules> Configuring npm
evcc-0.106.3-go-modules> 
evcc-0.106.3-go-modules> ERROR: no dependencies were specified
evcc-0.106.3-go-modules> Hint: set `npmDeps` if using these hooks individually. If this is happening with `buildNpmPackage`, please open an issue.
```

```
  npmDeps = fetchNpmDeps {
    inherit src;
    hash = "";
  };

  nativeBuildInputs = [
    nodejs
    npmHooks.npmConfigHook
  ];
```

I think the config hook runs before the fetcher.
