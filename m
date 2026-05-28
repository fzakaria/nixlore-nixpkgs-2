From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd user configuration broken after system update, makes session fail
Date: Thu, 28 May 2026 18:25:58 +0000
Message-ID: <114140.c4567048464@nixpkgs.nixlore.dev>
In-Reply-To: <114140@nixpkgs.nixlore.dev>
References: <114140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114140#issuecomment-4567048464
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the answer is to not use imperative commands to point at changeable symlinks, but rather actually use your config to manage these things. `systemctl enable` is inadvisable on NixOS or any system where you're using service files provided by nix.
