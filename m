From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: Always symlink nginx configuration to /etc/nginx/nginx.conf
Date: Wed, 14 Dec 2022 12:34:58 +0000
Message-ID: <164100.c1351277184@nixpkgs.nixlore.dev>
In-Reply-To: <164100@nixpkgs.nixlore.dev>
References: <164100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164100#issuecomment-1351277184
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the diff again, we should maybe also change `configPath` with this. Otherwise the file in /etc won't be used if `enableReload` is `false`. Although the file in /etc would just be a symlink (to a symlink) to the actualy config file.
