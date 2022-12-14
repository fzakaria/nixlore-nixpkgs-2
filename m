From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grafana: allow `@chown` syscalls when using unix sockets
Date: Wed, 14 Dec 2022 13:36:32 +0000
Message-ID: <205865.c1351365580@nixpkgs.nixlore.dev>
In-Reply-To: <205865@nixpkgs.nixlore.dev>
References: <205865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205865#issuecomment-1351365580
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Grafana won't be able to change group to anything the grafana user is not a member of.

`users.users.grafana.extraGroups = [ "nginx" ];` is an expedient way to make it work, even if you might not want to do that in production.
