From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wine{Unstable,Staging}: 5.20 -> 5.21 / wineStable: 5.0.2 -> 5.0.3 / airwave: mark as broken
Date: Wed, 11 Nov 2020 14:01:33 +0000
Message-ID: <103233.c725439704@nixpkgs.nixlore.dev>
In-Reply-To: <103233@nixpkgs.nixlore.dev>
References: <103233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103233#issuecomment-725439704
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue while running nixpkgs-review on my end (still ongoing):

```
error: --- Error --- nix-daemon
builder for '/nix/store/h0gk3a0bq9piz2hz28rbd3pnkdwc3rm9-airwave-1.3.3.drv' failed with exit code 1; last 10 log lines:
  -- Detecting CXX compile features
  -- Detecting CXX compile features - done
  -- VSTSDK_PATH is set to /nix/store/65l493prjwzxvnj6dwyjh3jx1bbz4khi-vst-sdk_3.7.0_build-116_2020-07-31/VST2_SDK
  CMake Error at CMakeLists.txt:65 (message):
    VST SDK is not found.  You should set the VSTSDK_PATH variable to the
    directory, where your copy of the VST SDK is located.
  
  
  -- Configuring incomplete, errors occurred!
  See also "/build/source/build/CMakeFiles/CMakeOutput.log".
```

That's after downloading the SDK zip file by hand and adding it to the store as suggested by the `requireFile` builder. The nix store path exists and contains `public.sdk`, is that expected?
