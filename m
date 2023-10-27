From: "GlaciusTW" <GlaciusTW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker image scanning issue
Date: Fri, 27 Oct 2023 05:13:26 +0000
Message-ID: <240509.c1782305724@nixpkgs.nixlore.dev>
In-Reply-To: <240509@nixpkgs.nixlore.dev>
References: <240509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240509#issuecomment-1782305724
X-GitHub-Login: GlaciusTW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got similar error, no matter relative path or absolute path used.

command I am running:
docker run -v /Users/hsuehhsiaoching/Projects/gaia_nutrition:/working-dir ghcr.io/fluidattacks/makes/amd64 m gitlab:fluidattacks/universe@trunk /skims scan ./config.yaml

my folder structure:
Projects
ㄴ dockerfile
ㄴ repo
....ㄴconfig.yaml
OS: Mac OS

No matter running the command inside the repo folder or outside, always result in same error, which starts with:
2023-10-27 11:05:00 error:
2023-10-27 11:05:00        … while evaluating the attribute 'envAll' of the derivation 'config.json'
2023-10-27 11:05:00 
2023-10-27 11:05:00        at /nix/store/12k7q5jvavr6gcabx2dlnfaksvvjqrpy-source/src/args/make-derivation/default.nix:92:7:
2023-10-27 11:05:00 
2023-10-27 11:05:00            91|       builder = "${__nixpkgs__.bash}/bin/bash";
2023-10-27 11:05:00            92|       name = toDerivationName name;
2023-10-27 11:05:00              |       ^
2023-10-27 11:05:00            93|       outputs = ["out"];
2023-10-27 11:05:00 
2023-10-27 11:05:00        … while evaluating call site
2023-10-27 11:05:00 
2023-10-27 11:05:00        at «none»:0: (source not available)
2023-10-27 11:05:00 
2023-10-27 11:05:00        … while calling anonymous lambda
2023-10-27 11:05:00 
2023-10-27 11:05:00        at /nix/store/12k7q5jvavr6gcabx2dlnfaksvvjqrpy-source/src/args/make-derivation/default.nix:27:9:
...
...
...
────────────────────────── 🧐 Failed with exit code 1 ──────────────────────────

In config.yaml I only changed 'path' to 'sast', rest are the same as sample downloaded from https://appdefensealliance.dev.
