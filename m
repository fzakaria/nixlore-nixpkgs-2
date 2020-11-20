From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cre2: 0.3.0 -> 0.3.6
Date: Fri, 20 Nov 2020 14:38:22 +0000
Message-ID: <104127.c731207763@nixpkgs.nixlore.dev>
In-Reply-To: <104127@nixpkgs.nixlore.dev>
References: <104127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104127#issuecomment-731207763
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You are right, but interestingly the hash didn't change with 0.3.6

That's because you did not change the hash and nix used the old sources (because they were sources already downloaded matching the hash you specified).

1. Replace all digits in hash with "0" (you can also use `sha256 = stdenv.lib.fakeSha256`)
2. Run the build again to obtain the new hash.
