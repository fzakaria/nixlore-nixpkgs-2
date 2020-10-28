From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_cloudcompare:_2.11.0_=E2=86=92_2.11.2?=
Date: Wed, 28 Oct 2020 12:18:45 +0000
Message-ID: <101879.r518599325@nixpkgs.nixlore.dev>
In-Reply-To: <101879@nixpkgs.nixlore.dev>
References: <101879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101879#pullrequestreview-518599325
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I was wrong with writing `in > 2.11.0` in the code when writing the previous version of the derivation; even though those changes were in CloudCompare's `master`, they didn't go into 2.11 and I'm not sure they will go into 2.12 either.

Thus the build emits:

```
CMake Warning at CC/CMakeLists.txt:33 (message):
  CCLib configured without parallel algorithm capabilities - see
  COMPILE_CC_CORE_LIB_WITH_TBB
```

Also the removed

```diff
-    # As of writing includes (https://github.com/CloudCompare/CloudCompare/blob/a1c589c006fc325e8b560c77340809b9c7e7247a/.gitmodules):
-    # * libE57Format
-    # * PoissonRecon 
```

is still true, and the submodules are even growing, so we should keep that comment.

I'll fix these two things myself in a moment.
