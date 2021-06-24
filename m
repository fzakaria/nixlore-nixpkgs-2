From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypress: 7.5.0 -> 7.6.0
Date: Thu, 24 Jun 2021 10:28:44 +0000
Message-ID: <127960.c867525687@nixpkgs.nixlore.dev>
In-Reply-To: <127960@nixpkgs.nixlore.dev>
References: <127960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127960#issuecomment-867525687
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wondering if we could automate these kinds of updates (including creating a PR), given how frequently they release new versions...

ryantm should do it once in a while.

I am using the following to auto create and push an update.

```
nix-update-auto() {
  # shellcheck disable=SC2207
  args=($(getopt --unquoted --options "hf:v:r:" --long "help,build,test,commit,version-regex:,run:,shell:,version:" -- "$@"))
  (
    set -e
    if [[ $(git rev-parse --symbolic-full-name --abbrev-ref HEAD) != "${args[*]: -1}" ]]; then
      git checkout master
      git checkout -b "${args[@]: -1}"
    fi
    nix-update --commit "${args[@]}"
    nix-update --build "${args[@]}"
    git push
  )
}
```
