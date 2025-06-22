From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: Empty Files on chunked uploads
Date: Sun, 22 Jun 2025 23:42:15 +0000
Message-ID: <252980.c2994531853@nixpkgs.nixlore.dev>
In-Reply-To: <252980@nixpkgs.nixlore.dev>
References: <252980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252980#issuecomment-2994531853
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> please double-check perhaps I'm missing something

@Ma27, I double-checked, and it turns out this is just a test bug. The remote file is missing bytes 0, 10, and 13 from the local file. This is documented in `man curl`:

> When `-d`, `--data` is told to read from a file like that, carriage returns, newlines and null bytes are stripped out.

The fix is to just use `--data-binary`. I've opened with this feature and a (now working) test: https://github.com/NixOS/nixpkgs/pull/419120
