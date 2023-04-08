From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.w1thermsensor: init at 2.0.0
Date: Sat, 08 Apr 2023 03:52:38 +0000
Message-ID: <225226.c1500780479@nixpkgs.nixlore.dev>
In-Reply-To: <225226@nixpkgs.nixlore.dev>
References: <225226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225226#issuecomment-1500780479
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tests fail on python311. Best to report this upstream, if noone hasn't. We can disable the tests if it doesn't affect functionality, or disable the package on python311, if it does.

It looks like basic functionality works on python311:

```
[root@bedroom-pi:~/nixpkgs]# nix shell -L '.#python311.pkgs.w1thermsensor'
...
[root@bedroom-pi:~/nixpkgs]# w1thermsensor all
Got temperatures of 4 sensors:
  Sensor 1 (000002b1bcc5) measured temperature: 19.5 celsius
  Sensor 2 (0120541bbaa7) measured temperature: 5.81 celsius
  Sensor 3 (00000284c7a7) measured temperature: 20.69 celsius
  Sensor 4 (000002849de2) measured temperature: 29.0 celsius
```

So, I've updated the PR to disable the tests on 3.11 for now and filed https://github.com/timofurrer/w1thermsensor/issues/116 for the test failure.
