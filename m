From: "Nihlus" <Nihlus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.fetchgit not deterministic when fetching submodules
Date: Thu, 12 Oct 2023 14:08:32 +0000
Message-ID: <100498.c1759683232@nixpkgs.nixlore.dev>
In-Reply-To: <100498@nixpkgs.nixlore.dev>
References: <100498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100498#issuecomment-1759683232
X-GitHub-Login: Nihlus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kjeremy Hey, sorry about the long wait - things have been busy here and I kept forgetting to check.

Essentially, I call it right after the clone from a specific tag and branch, and then I pack the results into a deterministic tarball. It boils down to this (assuming UPSTREAM_BUNDLE is a git bundle made from a detached head checkout with submodules updated and initialized):

```make
$(UPSTREAM_TARBALL): $(UPSTREAM_BUNDLE)
    git clone ${UPSTREAM_BUNDLE} -b ${PACKAGE_VERSION} --single-branch ${TMP_CLONE}
    make-deterministic.sh ${TMP_CLONE}
    tar -C ${TMP_CLONE}/../ --sort=name --mtime=@${SOURCE_DATE_EPOCH} --owner=0 --group=0 --numeric-owner --pax-option=exthdr.name=%d/PaxHeader/%f,delete=atime,delete=ctime -cf - ${BUILD_NAME} | gzip -n > ${UPSTREAM_TARBALL}
```
