From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Password hashes from mkpasswd result in unusable passwords
Date: Mon, 12 Sep 2022 15:55:42 +0000
Message-ID: <136104.c1243946565@nixpkgs.nixlore.dev>
In-Reply-To: <136104@nixpkgs.nixlore.dev>
References: <136104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136104#issuecomment-1243946565
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fadenb can you confirm you you indeed used `sha-512` and the prefix is `$6$`? I think this issue is invalid because people forgot to add the hashing method to the `mkpasswd` call. Yescrypt is the new default in `mkpasswd` which is not supported in nixpkgs yet: #147312

There is a draft PR #181764 and I also tried fixing this in the past but it's complicated and requires lots of rebuilds. :slightly_frowning_face:
