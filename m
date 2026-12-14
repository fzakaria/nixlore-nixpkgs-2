From: "ernestoittig" <ernestoittig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fetching paths from cache.nixos.org can get 'stuck'
Date: Mon, 14 Dec 2026 03:56:07 +0000
Message-ID: <160289.c7687043147@nixpkgs.nixlore.dev>
In-Reply-To: <160289@nixpkgs.nixlore.dev>
References: <160289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160289#issuecomment-7687043147
X-GitHub-Login: ernestoittig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been hitting the same problem. The freeze happens right after a line like this is logged with `--debug` on:
```
pausing transfer for 'https://cache.nixos.org/[...]': download buffer is full (1048594 > 1048576)
```

I was able to circumvent it by increasing the buffer size with `--option download-buffer-size 524288000`.
