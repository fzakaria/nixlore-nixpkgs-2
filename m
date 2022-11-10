From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prometheus "Failed to create directory for logging active queries" error
Date: Thu, 10 Nov 2022 18:18:57 +0000
Message-ID: <200556.c1310706638@nixpkgs.nixlore.dev>
In-Reply-To: <200556@nixpkgs.nixlore.dev>
References: <200556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200556#issuecomment-1310706638
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be that the program expects `0777` as the file permission...

https://github.com/prometheus/prometheus/blob/b1566f761ef7d1c8ab6446afd017c0ce17e9224e/promql/query_logger.go#L111
