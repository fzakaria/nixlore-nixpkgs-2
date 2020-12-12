From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Initrd improvements
Date: Sat, 12 Dec 2020 19:59:02 +0000
Message-ID: <97145.c743807904@nixpkgs.nixlore.dev>
In-Reply-To: <97145@nixpkgs.nixlore.dev>
References: <97145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97145#issuecomment-743807904
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I now actually read the bash code in `append-initrd-secrets`, and I don't get whats happening there. Maybe I am stupid or something, but if I read that correctly, we create a new archive, compress that, and then literally append it to the existing compressed one. That shouldn't work, since compression and concatenation don't commute?
I would have expected the code to decompress, add the new content and recompress..
