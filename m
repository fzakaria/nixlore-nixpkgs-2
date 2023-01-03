From: "jdbaldry" <jdbaldry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Tue, 03 Jan 2023 15:50:29 +0000
Message-ID: <201562.c1369927492@nixpkgs.nixlore.dev>
In-Reply-To: <201562@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#issuecomment-1369927492
X-GitHub-Login: jdbaldry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just spent a little while looking into make use of systemd sandboxing and have a question of module design practice.

The defaults specified for each option are currently set to match the defaults set by the application itself if no alternative is specified.

For NixOS modules, is it generally preferred that we ignore application defaults and provide our own? If it is not generally preferred, is it occasionally preferred for reasons such as security?

Assuming a yes to either of the previous questions, and given the requirement for relative paths for StateDirectory and similar directives, should the module attempt to do anything smart when the user sets these flags to values that are not compatible?
