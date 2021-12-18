From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: What is the correct way to disable directory indexing declaratively, using the nixos options in services.wordpress or services.httpd?
Date: Sat, 18 Dec 2021 15:41:36 +0000
Message-ID: <151159.c997219722@nixpkgs.nixlore.dev>
In-Reply-To: <151159@nixpkgs.nixlore.dev>
References: <151159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151159#issuecomment-997219722
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> define('FS_METHOD', 'direct');

I think we should set this in the module by default. Because then as far as I remember the FTP upload dialog doesn't show and as it's readonly anyways that's just more logical for the user.


Would need to test if it actually does directory indexes currently but we should probably set `Options -Indexes`

> but they can't find the .htaccess file in the /nix/store/

It's readonly anyways so that doesn't work.

> Note, when other plugins are activate this directory indexing error is not thrown, so I'm not even sure if this is a security issue or not?

Most plugins probably don't check that.

P.S.: The wordpress module is really broken see https://github.com/NixOS/nixpkgs/pull/135966
