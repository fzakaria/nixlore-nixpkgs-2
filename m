From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages.orval: init at 6.9.6
Date: Sun, 28 Aug 2022 09:53:13 +0000
Message-ID: <186921.c1229421483@nixpkgs.nixlore.dev>
In-Reply-To: <186921@nixpkgs.nixlore.dev>
References: <186921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186921#issuecomment-1229421483
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Known problems with nix:

- Orval generates different outputs as it is a little impure. (6.9.x)
   - e.g failed to import @tanstack/react-query 

Just a brief comment to all users, that want to use the (orval) generator within a seperate build step for your node projects. 
Orval in the current version (6.9.x) does search for your package.json and if it does not find anything, because you are in a different build-step in your isolated nix-builds it makes predictions about your project. If you cannot use the generated code you must either manually harmonize the dependencies of orval and your project, or (recommended) include the package.json of the project you want to generate your client for. [example see here](https://orval.dev/reference/configuration/output#packagejson)

[#anymaniax/orval/issues/558](https://github.com/anymaniax/orval/issues/558)
The maintainer replied that he will fix this impurity in a future version. Until then we unfortunately have to deal with it.
