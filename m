From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vsftpd: add userlist type
Date: Sun, 31 Jan 2021 11:54:59 +0000
Message-ID: <111441.c770370535@nixpkgs.nixlore.dev>
In-Reply-To: <111441@nixpkgs.nixlore.dev>
References: <111441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111441#issuecomment-770370535
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This individual change is fine, but userlistFile should be filled in from this option as something stronger than a default, to prevent careless overriding. Something like 
`services.vsftpd.userlistFile = lib.mkIf (cfg.userlist != []) (pkgs.writeText "userlist" (concatMapStrings (x: "${x}\n") cfg.userlist);`?
