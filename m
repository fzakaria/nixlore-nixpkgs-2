From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib: hash triggers after converting them to string in systemd-lib
Date: Sun, 07 May 2023 01:12:32 +0000
Message-ID: <230316.c1537259859@nixpkgs.nixlore.dev>
In-Reply-To: <230316@nixpkgs.nixlore.dev>
References: <230316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230316#issuecomment-1537259859
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco You're right. It seems quite complex to transform a string through a injective mapping to a space that does not include line breaks and is also a valid systemd string. Using a hash directly would be much simpler. If we only care about whether the inputs and outputs match and do not need to manually inspect the contents, this seems to be the simplest solution.
