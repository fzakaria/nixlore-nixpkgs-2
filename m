From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: Wrap once
Date: Mon, 30 May 2022 09:56:42 +0000
Message-ID: <175104.c1140952241@nixpkgs.nixlore.dev>
In-Reply-To: <175104@nixpkgs.nixlore.dev>
References: <175104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175104#issuecomment-1140952241
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @klemensn Did you notice any disadvantages for keepassxc through the double wrapping? For me it works fine.

Multiple wrappers still work fine but change the program's effective `argv[0]`, i.e. the process runs as `.keepassxc-wrapped` rather than `keepassxc`, which in turn can hurt you if you match for exact process names, e.g. with earlyoom(1)'s `--avoid ^keepassxc$`.
