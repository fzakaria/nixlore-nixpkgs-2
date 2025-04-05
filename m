From: "lopter" <lopter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Syncthing service doesn't delete folders when `overrideFolders = true`, and folder IDs contain a `/`.
Date: Sat, 05 Apr 2025 02:14:48 +0000
Message-ID: <259748.c2780141971@nixpkgs.nixlore.dev>
In-Reply-To: <259748@nixpkgs.nixlore.dev>
References: <259748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259748#issuecomment-2780141971
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I was just playing with that, and from what I can see this is an upstream issue: using `curl`, you can't `GET` a folder with a `/` in its id (written either literally or as `%2F`), it seems to be routing a problem since you get a straight 404, where as if you otherwise put some other id that doesn't exists it returns a proper error message.
