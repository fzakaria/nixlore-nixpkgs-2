From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitter: init at unstable-2021-07-18
Date: Sun, 25 Jul 2021 12:16:45 +0000
Message-ID: <131255.c886193471@nixpkgs.nixlore.dev>
In-Reply-To: <131255@nixpkgs.nixlore.dev>
References: <131255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131255#issuecomment-886193471
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nitter needs to be run in a folder that contains public folder (found in the derivation output) and nitter.conf. I have no idea on how to do that cleanly. 

I suspect you should write a nixos module that does the right symlinks in /var/lib/nitter and starts the process.

Alternatively, it would be possible to patch the source to replace `public` by `$out/share/nitter/public`. Then the user is only required to provide the configuration file.

(Note that the public folder is probably better installed in `$out/share/something` than directly in `$out`, like in FHS but with $out replacing /usr)
