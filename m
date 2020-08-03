From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: add test for login
Date: Mon, 03 Aug 2020 20:19:01 +0000
Message-ID: <94617.r460294883@nixpkgs.nixlore.dev>
In-Reply-To: <94617@nixpkgs.nixlore.dev>
References: <94617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94617#pullrequestreview-460294883
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The tests are successful but IMHO they're not testing the actual login and don't fail because of the failed login message containing the keyword `Admin`. I've found this nice tutorial on how to test it: https://www.dokuwiki.org/tips:curl_login but there seems to be issues with the usersFile (permissions?), too.

While debugging, I've also noticed an error in the original service: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/dokuwiki.nix#L98 

There is `users.auth.php` instead of `acl.auth.php`
