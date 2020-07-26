From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud: restrict web server support to nginx; stop sharing nginx user/group; improve setup service
Date: Sun, 26 Jul 2020 09:03:40 +0000
Message-ID: <93584.c663961475@nixpkgs.nixlore.dev>
In-Reply-To: <93584@nixpkgs.nixlore.dev>
References: <93584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93584#issuecomment-663961475
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please check https://github.com/NixOS/nixpkgs/pull/93584/commits/6ee30041327343137bab79cf924eac1a17ad0d5c.
  - removed optons cfg.user, cfg.groups
  - add option `serverUser` which is required when not using nginx
  - add `serverUser` to nextcloud group
  - set user/group to "nextcloud" for nextcloud services
  - make setup-service non-root

Did not yet implement a solution for fixing group ownership of files for existing installations. Your suggestions are welcome.
