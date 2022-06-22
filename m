From: "Nihlus" <Nihlus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.fetchgit not deterministic when fetching submodules
Date: Wed, 22 Jun 2022 10:19:01 +0000
Message-ID: <100498.c1162917591@nixpkgs.nixlore.dev>
In-Reply-To: <100498@nixpkgs.nixlore.dev>
References: <100498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100498#issuecomment-1162917591
X-GitHub-Login: Nihlus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been working on some reproducible builds in Debian which use submodules, and have based that code off of the prefetch routine referenced here. The following script successfully creates a usable and deterministic clone for a repo with submodules of any depth and reference location in my tests - feel free to test and adapt as needed.

```bash
#!/usr/bin/env bash

set -euf -o pipefail

#
# Enumerates the various nondeterministic data objects in a git repository that 
# should be deleted.
#
declare -ra NONDETERMINISTIC_DATA=(
    "logs"
    "hooks"
    "index"
    "FETCH_HEAD"
    "ORIG_HEAD"
    "config"
    "refs/remotes/origin/HEAD"
)

#
# Cleans the submodules in the given directory, removing nondeterministic data.
# @param MODULES_DIR The submodule directory to clean
#
function clean_submodules() {
    local -r MODULES_DIR="${1}"

    for module_dir in $(find "${MODULES_DIR}" -mindepth 1 -maxdepth 1 -type d)
    do
        for d in "${NONDETERMINISTIC_DATA[@]}"; do
            rm -rf "${module_dir}/${d}"
        done

        # Clean nested submodules
        if [[ -d "${module_dir}/modules" ]]; then
            clean_submodules "${module_dir}/modules"
        fi
    done
}

#
# Cleans the given git repository, removing nondeterministic data and repacking
# its objects.
# @param REPO The local git repository to clean.
# 
function clean_repo() {
    local -r REPO="${1}"

    cd "${REPO}"

    # Clean submodules, if any
    if [[ -d .git/modules ]]; then
        clean_submodules .git/modules
    fi

    # Remove files that contain timestamps or other nondeterministic properties
    for d in "${NONDETERMINISTIC_DATA[@]}"; do
        rm -rf ".git/${d}"
    done

    # Remove remote branches
    git branch -r | while read branch; do
        git branch -rD "${branch}" >&2
    done

    # Remove unreachable tags
    local -r MAYBE_TAG="$(git tag --points-at HEAD)"
    git tag --contains HEAD | while read tag; do
        if [[ "${tag}" != "${MAYBE_TAG}", ]]; then
            git tag -d "${tag}" >&2
        fi
    done

    # Do a full repack. Must run single-threaded or determinism is lost.
    git -c pack.threads=1 repack -A -d -f
    rm -f .git/config

    # Garbage collect unreferenced objects
    git gc --prune=all --keep-largest-pack
}

#
# The main entry point of the program.
# @param REPO The local git repository to clean.
#
function main() {
    local -r REPO="${1}"

    # Run in subshell to not touch working directory
    ( clean_repo "${REPO}" )
}

main ${@}
```

I elected not to delete `.git/objects/info/packs` and `.git/object/pack` for the sake of backwards compatibility, and it appears to work fine without it.
