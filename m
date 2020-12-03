From: "hamburger1984" <hamburger1984@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Plasma 5.20
Date: Thu, 03 Dec 2020 15:24:07 +0000
Message-ID: <104810.c738076184@nixpkgs.nixlore.dev>
In-Reply-To: <104810@nixpkgs.nixlore.dev>
References: <104810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104810#issuecomment-738076184
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to understand the circle..

`git clone git@github.com:Thra11/nixpkgs.git`
`cd nixpkgs`
`git checkout plasma-5-20`

Remove everything related to "user-manager" from pkgs/desktop/plasma-5/default.nix!

`export NIXPKGS="$(pwd)"`
`nix-build $NIXPKGS -A plasma5 -vvvvv 2>&1 | tee ../plasma5_build.log`
`cd ..`
`wget https://gist.github.com/hamburger1984/7e23e3de3965ba0ca3954c948eacd140/raw/beab4fcb5503e39ff98bfdb8fe9eb158c6ddc83e/analyze_build.py`
`python analyze_build.py -l plasma5_build.log`

--> https://gist.github.com/hamburger1984/77d15d4b27c7b49b528a7ecadb8ea5c2

(using this script: https://gist.github.com/hamburger1984/7e23e3de3965ba0ca3954c948eacd140)
