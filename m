From: "juliendehos" <juliendehos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cxxtools: 2.2.1 -> unstable-2021-12-23; tntnet: 2.2.1 -> unstable-2021-03-29
Date: Mon, 16 May 2022 10:00:21 +0000
Message-ID: <172976.c1127470385@nixpkgs.nixlore.dev>
In-Reply-To: <172976@nixpkgs.nixlore.dev>
References: <172976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172976#issuecomment-1127470385
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that there is an incompatibility between the `TZDIR` environment variable and the way `cxxtools` handles the timezone files.
 ```
$ TZDIR="" ./result/bin/cxxtz
Usage: ./result/bin/cxxtz {options} {times}

Synopsis:
current time in time zone Pacific/Nauru
 ./result/bin/cxxtz -c -z Pacific/Nauru
dump information about the current time zone
 ./result/bin/cxxtz -d
output some GMT times in the time zone
 ./result/bin/cxxtz '2017-03-26 01:00:00' '2017-03-26 00:59:59'

Options:
 -a             list all valid time zones
 -z <timezone>  specify time zone (default: system time zone)
 -Z             output time zone of the system
 -d             dump time zone informations
 -c             output current time in the specified time zone
 -u             print current utc time
 -r             reverse
 -e             early flag (with -r take earlier time if ambiguous)
 -l             late flag (with -r take later time if ambiguous)
 -v             output previous and next change of dst
```
