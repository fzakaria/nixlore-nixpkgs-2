From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init at 1.5
Date: Thu, 29 Oct 2020 18:46:52 +0000
Message-ID: <101933.c718950127@nixpkgs.nixlore.dev>
In-Reply-To: <101933@nixpkgs.nixlore.dev>
References: <101933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101933#issuecomment-718950127
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `nix show-derivation -f. julia_15` I couldn't find a difference between the derivation here, merged to current master, and the derivation on your `julia_15` branch (Using `hub pr checkout`). To be precise, I run:

```
git checkout julia_15
nix show-derivation -f. julia_15 > julia-original.json
git checkout master
git pull
curl -Ls https://github.com/NixOS/nixpkgs/pull/101933.patch | git apply
nix show-derivation -f. julia_15 > julia-merged-to-master.json
diff julia*.json
```

For my PR I haven't tested these differences.
