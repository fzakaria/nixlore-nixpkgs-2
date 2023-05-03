From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] verilog: 11.0 -> 12.0
Date: Wed, 03 May 2023 23:31:25 +0000
Message-ID: <229364.c1533879829@nixpkgs.nixlore.dev>
In-Reply-To: <229364@nixpkgs.nixlore.dev>
References: <229364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229364#issuecomment-1533879829
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, there are two legitimate failures on `aarch64`, both of them being the following tests:

```
                    br1029a: ==> Failed - output does not match gold file.
                    br1029b: ==> Failed - output does not match gold file.
```

https://github.com/steveicarus/ivtest/blob/master/ivltests/br1029a.v
https://github.com/steveicarus/ivtest/blob/master/ivltests/br1029b.v

These test the output functionality of floating point formatting, it seems. I wonder what the issue here is...
