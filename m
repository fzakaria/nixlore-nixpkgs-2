From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /config/users-groups: moving from `users...hashedPassword` to `passwordFile` breaks `/etc/shadow`
Date: Thu, 22 Dec 2022 15:34:02 +0000
Message-ID: <99433.c1362979260@nixpkgs.nixlore.dev>
In-Reply-To: <99433@nixpkgs.nixlore.dev>
References: <99433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99433#issuecomment-1362979260
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can still be reproduced on 22.11 and unstable channels.

The /etc/shadow file is not updated when we change the path of the file in passwordFile nor when updating the contents of the passwordFile. I can't pinpoint the issue in the code but I'm sure that it has something to do with the file users-groups.nix or update-user-groups.pl
