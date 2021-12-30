From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-manager: 2021-03-21 -> 2021-12-25
Date: Thu, 30 Dec 2021 02:33:59 +0000
Message-ID: <152243.c1002847106@nixpkgs.nixlore.dev>
In-Reply-To: <152243@nixpkgs.nixlore.dev>
References: <152243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152243#issuecomment-1002847106
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, it seem not to work

```
[nix-shell:~/.cache/nixpkgs-review/pr-152243]$ home-manager
/nix/store/xzl95q6n5cn95ifxmp00qhdxc4k1f6rm-home-manager-2021-12-25/bin/home-manager: line 12: @HOME_MANAGER_LIB@: No such file or directory
```

shouldn't those be replaced by the build?

```
#!/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash

# Prepare to use tools from Nixpkgs.
PATH=@DEP_PATH@${PATH:+:}$PATH

set -euo pipefail

export TEXTDOMAIN=home-manager
export TEXTDOMAINDIR=@OUT@/share/locale

# shellcheck disable=1091
source @HOME_MANAGER_LIB@
...
```
