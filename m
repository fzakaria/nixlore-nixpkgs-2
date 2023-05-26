From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {caddy2,h2o}: use hash of path as ETag in Nix store (take 2)
Date: Fri, 26 May 2023 01:35:33 +0000
Message-ID: <222354.c1563700377@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354#issuecomment-1563700377
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually instead of adding nix specific logics, we can simply append the inode number to the etag, it works for nix in most cases. It is done as such in actix-files: https://github.com/actix/actix-web/blob/17218dc6c88848938cebc560deafbf1c2184fa56/actix-files/src/named.rs#L379, which is used by miniserve.
