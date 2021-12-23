From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standardize "Mavenization" for all Gradle Builds
Date: Thu, 23 Dec 2021 13:05:43 +0000
Message-ID: <151524.c1000291140@nixpkgs.nixlore.dev>
In-Reply-To: <151524@nixpkgs.nixlore.dev>
References: <151524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151524#issuecomment-1000291140
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this implementation in Bash.
```bash
#! /usr/bin/env bash

IN=${1:-${GRADLE_USER_HOME:-~/.gradle}}
OUT=${2:-${out}}

for dep in $(find "$IN/caches/modules-2" -type f -regex '.*\.\(jar\|pom\)')
do
    IFS='/' read -r -a component <<< "$dep"
    echo "install -Dm444 $dep $OUT/${component[-5]//./\/}/${component[-4]}/${component[-3]}/${component[-1]}"
done
```
Now where in the tree do such things live?
