From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PHP composer question
Date: Wed, 20 Apr 2022 06:11:03 +0000
Message-ID: <169363.c1103508059@nixpkgs.nixlore.dev>
In-Reply-To: <169363@nixpkgs.nixlore.dev>
References: <169363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169363#issuecomment-1103508059
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because we expose three variations of composer,
- `php74.packages.composer`
- `php80.packages.composer` (aliased as `php.packages.composer`)
- `php81.packages.composer`

So if you install one of these you'd get a composer using that version of composer. If we "just" provided `composer.phar` in the path it wouldn't be reproducible since it would rely on the user also having PHP installed to a path, but not just that, it would also rely on the user having `unzip` installed to a path (which is also wrapped into the same wrapper).
