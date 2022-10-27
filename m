From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireshark: 3.6.5 -> 4.0.1
Date: Thu, 27 Oct 2022 22:48:04 +0000
Message-ID: <198120.c1294206072@nixpkgs.nixlore.dev>
In-Reply-To: <198120@nixpkgs.nixlore.dev>
References: <198120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198120#issuecomment-1294206072
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While trying to rebuild all dependent packages, I noticed that the `pyshark` python modules fail to build (and thus also `credslayer`, which depends on `pyshark`).

The problem is caused by failing tests, which in turn are caused by a change in the data format returned by wireshark for a command, the output of which is parsed by `pyshark`.
I proposed a fix for this in KimiNewt/pyshark#608.

I think that `credslayer` might be broken on `unstable` already.
