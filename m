From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moodle: 3.11.6 -> 4.0.1
Date: Thu, 30 Jun 2022 20:52:17 +0000
Message-ID: <177052.c1171664891@nixpkgs.nixlore.dev>
In-Reply-To: <177052@nixpkgs.nixlore.dev>
References: <177052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177052#issuecomment-1171664891
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok found the problem, PHP extensions json and xmlrpc have been removed by the commit you mention and they are required by moodle.

xmlrpc has been moved to PECL
json on the other hand is now always part of PHP (if not disabled on build)

I was able to install and run moodle on my aarch64 vm removing the missing dependencies.

Currently the service is not functional as opcache seems broken, still investigating
