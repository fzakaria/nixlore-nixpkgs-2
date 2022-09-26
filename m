From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: don't set phases
Date: Mon, 26 Sep 2022 07:15:11 +0000
Message-ID: <186899.c1257581496@nixpkgs.nixlore.dev>
In-Reply-To: <186899@nixpkgs.nixlore.dev>
References: <186899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186899#issuecomment-1257581496
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in my opinion `buildCommand` is the exact same "cannon"; it prevents the use of phases altogether, which in normal package expressions should be avoided.
```
    fi
    if [ -n "${buildCommand:-}" ]; then
        eval "$buildCommand"
        return 
    fi

    if [ -z "${phases:-}" ]; then
        phases="${prePhases:-} unpackPhase patchPhase ${preConfigurePhases:-} \
            configurePhase ${preBuildPhases:-} buildPhase checkPhase \
            ${preInstallPhases:-} installPhase ${preFixupPhases:-} fixupPhase installCheckPhase \
            ${preDistPhases:-} distPhase ${postPhases:-}";
    fi
```
