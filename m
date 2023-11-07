From: "azrdev" <azrdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/photoprism: init module
Date: Tue, 07 Nov 2023 20:34:55 +0000
Message-ID: <207567.c1799985107@nixpkgs.nixlore.dev>
In-Reply-To: <207567@nixpkgs.nixlore.dev>
References: <207567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207567#issuecomment-1799985107
X-GitHub-Login: azrdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe add a wrapper script around nsenter to manage the database easily. I had to to this manually to reindex faces:
> 
> ```
> sudo nsenter -t 467850 -m -S 64600 -G 64600 --wdns=/var/lib/photoprism /var/lib/photoprism/photoprism-manage faces index
> ```

That comment is so useful! Is there a proper way to build a wrapper script which does this to call photoprism  management commands from any user (with the appropriate privileges)? I'm thinking like `nextcloud-occ`
