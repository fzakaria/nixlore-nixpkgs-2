From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Comment.nvim doesn't work when lazyloaded
Date: Fri, 10 Jun 2022 12:06:47 +0000
Message-ID: <177092.c1152289381@nixpkgs.nixlore.dev>
In-Reply-To: <177092@nixpkgs.nixlore.dev>
References: <177092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177092#issuecomment-1152289381
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're probably hitting this: https://github.com/vim/vim/issues/1994, which arguably isn't a bug as Comment.nvim really shouldn't be abusing the after directory like it is.

Anyway, a workaround is manually doing `:runtime after/plugin/Comment.lua` after the plugin has been loaded, or better yet as a part of the lazy loading procedure.
