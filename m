From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchNpmDeps: allow package-json.lock symlinks
Date: Sat, 19 Nov 2022 05:32:24 +0000
Message-ID: <201731.c1320807500@nixpkgs.nixlore.dev>
In-Reply-To: <201731@nixpkgs.nixlore.dev>
References: <201731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201731#issuecomment-1320807500
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should there be a better way to add a package-lock.json instead of manually making a patch file


The following should now work and is a bit easier to handle IMO.

```nix
postPatch = ''
  ln -s ${./package-lock.json} package-lock.json
'';
```
