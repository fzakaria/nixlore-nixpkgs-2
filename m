From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unifi does not start in NixOS 23.05
Date: Fri, 10 Jan 2025 23:32:39 +0000
Message-ID: <236293.c2584835038@nixpkgs.nixlore.dev>
In-Reply-To: <236293@nixpkgs.nixlore.dev>
References: <236293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236293#issuecomment-2584835038
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had this issue when upgrading to 24.11.

(actually I thought I already upgraded to 24.11 but evidence seems to indicate I might have missed upgrading this box; hence what I thought should be a minor upgrade was a major upgrade).

The problem I see it is this setting:

[services.unifi.mongodbPackage](https://search.nixos.org/options?channel=unstable&show=services.unifi.mongodbPackage&from=0&size=50&sort=relevance&type=packages&query=services.unifi)

The default is `pkgs.mongodb-7_0`, which IIRC is too old; have a vague recollection this didn't work.

So I changed it to `mongodb-ce`, which is the latest version.

But that is the problem, you always get the latest version, with no regard to upgrading your current data. And it seems that mongodb-ce from 24.11 can't access the database from 24.05 (note I still haven't been able to find the mongodb logs).

Postgresql has a similar problem. They resolve it by making different versions of postgresql available so you can pin your required version and you don't upgrade until you are ready. Maybe mongodb needs to do something similar?

Of course, this could be something specific to how unifi uses mongodb too, in which case what I said above may not be applicable.
