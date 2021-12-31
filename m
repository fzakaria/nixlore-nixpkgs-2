From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.datafusion: init at 0.4.0
Date: Fri, 31 Dec 2021 01:34:16 +0000
Message-ID: <152763.rc776904755@nixpkgs.nixlore.dev>
In-Reply-To: <152763.patch.07d4a931fe69@nixpkgs.nixlore.dev>
References: <152763@nixpkgs.nixlore.dev> <152763.patch.07d4a931fe69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152763#discussion_r776904755
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -199,6 +199,7 @@ stdenv.mkDerivation rec {
>          "S3RegionResolutionTest.PublicBucket"
>          "S3RegionResolutionTest.RestrictedBucket"
>          "TestMinioServer.Connect"
> +        "TestS3FS.DeleteDir"

Strangely, I get a test failure with this:
```
[==========] Running 20 tests from 3 test suites.
[----------] Global test environment set-up.
[----------] 2 tests from S3OptionsTest
[ RUN      ] S3OptionsTest.FromAccessKey
[       OK ] S3OptionsTest.FromAccessKey (0 ms)
[ RUN      ] S3OptionsTest.FromAssumeRole
[       OK ] S3OptionsTest.FromAssumeRole (2 ms)
[----------] 2 tests from S3OptionsTest (3 ms total)

[----------] 2 tests from S3FileSystemRegionTest
[ RUN      ] S3FileSystemRegionTest.Default
[       OK ] S3FileSystemRegionTest.Default (2 ms)
[ RUN      ] S3FileSystemRegionTest.EnvironmentVariable
[       OK ] S3FileSystemRegionTest.EnvironmentVariable (0 ms)
[----------] 2 tests from S3FileSystemRegionTest (2 ms total)

[----------] 16 tests from TestS3FS
[ RUN      ] TestS3FS.GetFileInfoBucket
-- Arrow Fatal Error --
IOError: bind() failed: Operation not permitted
/private/tmp/nix-build-arrow-cpp-6.0.1.drv-0/apache-arrow-6.0.1/cpp/build/src/arrow/filesystem
```
This is confusing – I believe all tests used to run in darwin sandbox before
