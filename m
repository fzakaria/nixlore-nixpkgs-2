From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avoid setuptools_scm
Date: Thu, 23 Jul 2020 04:23:56 +0000
Message-ID: <93688.c662811904@nixpkgs.nixlore.dev>
In-Reply-To: <93688@nixpkgs.nixlore.dev>
References: <93688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93688#issuecomment-662811904
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The documentation seems to be the readme (at https://github.com/pypa/setuptools_scm).

In short, see the `Configuration parameters` section. **I didn't read it all.**

The way to provide a fallback (I didn't see anything about "overriding", but this should work for us) seems to be:
```
fallback_version: | A version string that will be used if no other method for detecting the version worked (e.g., when using a tarball with no metadata). If this is unset (the default), setuptools_scm will error if it fails to detect the version.
```

However, if github release tarballs are used, it is stated `parentdir_prefix_version` is intended for such.
```

parentdir_prefix_version: | If the normal methods for detecting the version (SCM version, sdist metadata) fail, and the parent directory name starts with parentdir_prefix_version, then this prefix is stripped and the rest of the parent directory name is matched with tag_regex to get a version string.  If this parameter is unset (the default), then this fallback is not used. This is intended to cover GitHub's "release tarballs", which extract into directories named projectname-tag/ (in which case parentdir_prefix_version can be set e.g. to projectname-).
```
