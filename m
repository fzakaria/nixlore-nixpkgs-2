From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-arango: init at 7.5.1
Date: Wed, 09 Nov 2022 02:25:57 +0000
Message-ID: <193783.c1308113920@nixpkgs.nixlore.dev>
In-Reply-To: <193783@nixpkgs.nixlore.dev>
References: <193783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193783#issuecomment-1308113920
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@WolfangAukang 
> 166 Illegal instruction

This suggests to me this ran into the portability issues I mentioned here: https://github.com/arangodb/arangodb/issues/17454

Can you do me a favor and send the output of

```
awk '
  /^(cpu family|vendor_id)[ \t]+:/ { print $0 }
  /^model[ \t]+:/ { printf("%s (%x)\n", $0, $3) }
' /proc/cpuinfo
```

 please?
