From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-crt-cpp: 0.19.8 -> 0.20.1
Date: Wed, 24 May 2023 16:38:24 +0000
Message-ID: <233742.c1561558296@nixpkgs.nixlore.dev>
In-Reply-To: <233742@nixpkgs.nixlore.dev>
References: <233742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233742#issuecomment-1561558296
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depender failure on x86_64-darwin in aws-sdk-cpp (a dependency of nix):
```
/tmp/nix-build-aws-sdk-cpp-1.11.37.drv-0/source/tests/aws-cpp-sdk-core-tests/aws/client/AwsConfigTest.cpp:190: Failure
Expected equality of these values:
  Aws::Client::UseRequestCompression::DISABLE
    Which is: 4-byte object <00-00 00-00>
  config.requestCompressionConfig.useRequestCompression
    Which is: 4-byte object <01-00 00-00>
[  FAILED  ] AWSConfigTestSuite.TestNoEnvAndConfigSetToFalseSetsUseRequestCompressionToFalse (0 ms)
/tmp/nix-build-aws-sdk-cpp-1.11.37.drv-0/source/tests/aws-cpp-sdk-core-tests/aws/client/AwsConfigTest.cpp:117: Failure
Expected equality of these values:
  Aws::Region::US_WEST_2
    Which is: "us-west-2"
  config.region
    Which is: "us-east-1"
/tmp/nix-build-aws-sdk-cpp-1.11.37.drv-0/source/tests/aws-cpp-sdk-core-tests/aws/client/AwsConfigTest.cpp:118: Failure
Expected equality of these values:
  "Dijkstra"
  config.profileName.c_str()
    Which is: "default"
[  FAILED  ] AWSConfigTestSuite.TestClientConfigurationSetsRegionToProfile (0 ms)
```
This looks similar to https://github.com/NixOS/nixpkgs/pull/136642#issuecomment-912871664. Maybe it is still flaky and should be disabled after all.
