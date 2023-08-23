From: "gngram" <gngram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Linux
Date: Wed, 23 Aug 2023 09:40:55 +0000
Message-ID: <245874.c1689632012@nixpkgs.nixlore.dev>
In-Reply-To: <245874@nixpkgs.nixlore.dev>
References: <245874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245874#issuecomment-1689632012
X-GitHub-Login: gngram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am able to fix this issue by providing extra config without quotes("). I assumed it is a path of firmware so it should start with ./ as per nix convention. But when you start with ./, same is passed to Linux. In runtime, firmware loader searches the firmware name without ./ which results failure in strcmp().
So finally when I specify space separated firmware paths without quotes and the path shouldn't start with ./ it works.
I think Nix should follow Linux way to specify the path, "space separated path in double quotes"
