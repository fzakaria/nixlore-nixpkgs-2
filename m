From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: remove flaky test
Date: Sat, 04 Sep 2021 00:09:47 +0000
Message-ID: <136642.c912871664@nixpkgs.nixlore.dev>
In-Reply-To: <136642@nixpkgs.nixlore.dev>
References: <136642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136642#issuecomment-912871664
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These flaky AWS tests are making me suspicious. Hydra failure:

```
/tmp/nix-build-aws-sdk-cpp-1.8.130.drv-0/source/aws-cpp-sdk-core-tests/aws/client/AWSClientTest.cpp:584: Failure
Expected equality of these values:
  Aws::Region::US_WEST_2
    Which is: "us-west-2"
  config.region
    Which is: "us-east-1"
/tmp/nix-build-aws-sdk-cpp-1.8.130.drv-0/source/aws-cpp-sdk-core-tests/aws/client/AWSClientTest.cpp:585: Failure
Expected equality of these values:
  "Dijkstra"
  config.profileName.c_str()
    Which is: "default"
```

This looks like a data race between:
https://github.com/aws/aws-sdk-cpp/blob/1.8.130/aws-cpp-sdk-core-tests/aws/client/AWSClientTest.cpp#L577
https://github.com/aws/aws-sdk-cpp/blob/1.8.130/aws-cpp-sdk-core-tests/aws/client/AWSClientTest.cpp#L744

What do you think? Maybe we should file an issue upstream and disable parallel testing instead. (The tests ran in 4 seconds on Hydra, so even in serial they should still be quick.)
