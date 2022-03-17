From: "mart-w" <mart-w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/paperless-ng: Unable to consume documents when classification model is present
Date: Thu, 17 Mar 2022 17:46:09 +0000
Message-ID: <164615.c1071142050@nixpkgs.nixlore.dev>
In-Reply-To: <164615@nixpkgs.nixlore.dev>
References: <164615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164615#issuecomment-1071142050
X-GitHub-Login: mart-w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to narrow it down to the `mbind` syscall; `systemd.services.paperless-ng-server.serviceConfig.SystemCallFilter = defaultServiceConfig.SystemCallFilter ++ [ "mbind" ];` solves the issue and does not expose unnecessary syscalls. I’m going to create a PR to get the fix upstream.
