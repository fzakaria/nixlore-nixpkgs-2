From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.pyopenssl: cleanup dependencies
Date: Sat, 02 Apr 2022 19:54:53 +0000
Message-ID: <165404.c1086711762@nixpkgs.nixlore.dev>
In-Reply-To: <165404@nixpkgs.nixlore.dev>
References: <165404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165404#issuecomment-1086711762
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says a923e194a3f21ed8a31367c96530a06756ed993e `python39Packages.pyopenssl: cleanup dependencies` broke `python3Packages.ndg-httpsclient` in `staging` as:

```
$ nix build -f. python3Packages.ndg-httpsclient -L
...
python3.9-ndg-httpsclient> installing
python3.9-ndg-httpsclient> Executing pipInstallPhase
python3.9-ndg-httpsclient> /build/source/dist /build/source
python3.9-ndg-httpsclient> Processing ./ndg_httpsclient-0.5.1-py3-none-any.whl
python3.9-ndg-httpsclient> ERROR: Could not find a version that satisfies the requirement pyasn1>=0.1.1 (from ndg-httpsclient) (from versions: none)
python3.9-ndg-httpsclient> ERROR: No matching distribution found for pyasn1>=0.1.1
```
