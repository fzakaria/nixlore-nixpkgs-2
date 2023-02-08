From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python39Packages.apache-beam` build failure on x86_64-linux as of `505dac8a`
Date: Wed, 08 Feb 2023 20:46:46 +0000
Message-ID: <215207.c1423218711@nixpkgs.nixlore.dev>
In-Reply-To: <215207@nixpkgs.nixlore.dev>
References: <215207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215207#issuecomment-1423218711
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

huh this is a weird failure to me since fasteners==0.18 at the time of this commit which should be working... building locally on this commit i get a different failure:
```
ERROR: Could not find a version that satisfies the requirement zstandard<1,>=0.18.0 (from apache-beam) (from versions: none)
ERROR: No matching distribution found for zstandard<1,>=0.18.0

error: builder for '/nix/store/qwp32nh9bq0gwncaazg7b7fbk9wlkzss-python3.10-apache-beam-2.43.0.drv' failed with exit code 1;
       last 10 log lines:
       > Finished executing setuptoolsBuildPhase
       > buildPhase completed in 1 minutes 1 seconds
       > installing
       > Executing pipInstallPhase
       > /build/source/sdks/python/dist /build/source/sdks/python
       > Processing ./apache_beam-2.43.0-cp310-cp310-linux_x86_64.whl
       > Requirement already satisfied: crcmod<2.0,>=1.7 in /nix/store/q7jd2h2qmdaf94v1vqzmiwfcc0h5nsfh-python3.10-crcmod-1.7/lib/python3.10/site-packages (from apache-beam==2.43.0) (1.7)
       > ERROR: Could not find a version that satisfies the requirement zstandard<1,>=0.18.0 (from apache-beam) (from versions: none)
       > ERROR: No matching distribution found for zstandard<1,>=0.18.0
```
very peculiar...
