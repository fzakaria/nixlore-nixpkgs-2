From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hadoop: security updates
Date: Wed, 13 Jul 2022 12:35:22 +0000
Message-ID: <179461.c1183167985@nixpkgs.nixlore.dev>
In-Reply-To: <179461@nixpkgs.nixlore.dev>
References: <179461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179461#issuecomment-1183167985
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, okay. I'm not sure what the best way to fix this is. We could make it pull the default version from x86 like:
```
version = if hasAttr stdenv.system versions then versions.${stdenv.system} else versions.x86_64-linux;
```

Is `--available` ignoring meta.platforms expected?
