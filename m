From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python39Packages.apache-beam` build failure on x86_64-linux as of `7554374d`
Date: Fri, 29 Jul 2022 11:39:32 +0000
Message-ID: <183172.c1199178988@nixpkgs.nixlore.dev>
In-Reply-To: <183172@nixpkgs.nixlore.dev>
References: <183172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183172#issuecomment-1199178988
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you try unpinning the dependency? If only the pinning is the problem than a revert is not justified.

From their changelog https://jira.mongodb.org/secure/ReleaseNote.jspa?projectId=10004&version=18463

https://jira.mongodb.org/browse/PYTHON-1298

>  It should be an easy upgrade for applications that previously upgraded to PyMongo 3.0, with most having to make no changes at all.

https://jira.mongodb.org/browse/PYTHON-2245

> However, PyMongo's implicit encoding/decoding behavior still does not comply with this specification as these changes are backward-incompatible. We MUST make these changes as part of the PyMongo 4.0 release and include a section about the change in the migration guide.

So maybe unpinning just works? Please give that a try.

Edit:

There is also https://pymongo.readthedocs.io/en/stable/changelog.html#changes-in-version-4-0 which suggests that more is involved.
