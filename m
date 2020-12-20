From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: support multiple `cargo` invocations
Date: Sun, 20 Dec 2020 19:31:47 +0000
Message-ID: <105825.c748650603@nixpkgs.nixlore.dev>
In-Reply-To: <105825@nixpkgs.nixlore.dev>
References: <105825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105825#issuecomment-748650603
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I must acknowledge that I don't really like this API. Possible suggestions:
* define a bash level function `runCargo` which runs cargo with all the default flags, and then it's possible to do
```nix
{
preBuild = ''
   runCargo --manifest-path foo bar
'';
}
```
* If the only possible use case is with different manifest paths, then make it possible to set `cargoBuildFlags` to a set with the path to the manifest as key and the flags as values.

What do you think?
