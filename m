From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python tests executed on source instead of artifacts
Date: Tue, 18 May 2021 18:11:36 +0000
Message-ID: <123561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123561
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The way python tests are executed in nixpkgs, it is likely that only the source is tested, not the build artifacts. Those are not necessarily the same.

The reason for this is that we execute our tests from the source directory (since it contains the `./tests/` dir).
But this directory usually also contains the main modules directory which has the same name as the module in $out.
Therefore the tests executed via `setup.py test`, `pytest` or  `nose` will actually import the python module from the unpacked source, not the one from $out.

Usually the files are the same and it is not an issue, but there is no guarantee for it. I was just wasting hours wondering why the extension modules of a python package were not found during the tests. They existed in $out, they just didn't exist in the source.

I think this issue is critical regarding reliability. Theoretically even if $out/lib would be empty most of our current tests would still succeed (I guess).

I think it would be good if we could come up with a generic solution for that, so that maintainers do not have to think about this.

We could: 
- patch the python interpreter to not prepend the current directory to  `sys.path`
- make sure to delete the relevant files from the source directory before starting tests (probably not trivial)
- Write our check hooks in a way so they will use another root dir. (But we don't even have hooks for some testing tools).

**Notify maintainers**
@FRidh @jonringer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123561
