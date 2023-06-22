From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go_1_21: init at 1.21rc3
Date: Thu, 22 Jun 2023 02:31:39 +0000
Message-ID: <238100.c1601932975@nixpkgs.nixlore.dev>
In-Reply-To: <238100@nixpkgs.nixlore.dev>
References: <238100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238100#issuecomment-1601932975
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems 1.21 breaks the `buildGoModule` FOD fetcher:
```
GOPROXY list is not the empty string, but contains no entries
```

Looks like we just need to fix `buildGoModule` in a backwards compatible way, the FOD hashes are still the same.
