From: "cript0nauta" <cript0nauta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: don't use generated luasocket
Date: Sun, 31 May 2020 19:39:48 +0000
Message-ID: <89145.c636518487@nixpkgs.nixlore.dev>
In-Reply-To: <89145@nixpkgs.nixlore.dev>
References: <89145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89145#issuecomment-636518487
X-GitHub-Login: cript0nauta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally discovered the root cause of the bug! It turns out that the github version of luasocket is compiled with `-fvisibility=hidden` but the luarocks version is not. This gcc flag fixes the issue of having duplicated symbols. This was a known problem of luasocket (see https://github.com/diegonehab/luasocket/issues/139) that I understand will be solved in the next luasocket release.

I'm closing this PR as I'll open another one disabling samba suport in mpv (and also packaging [simple-mpv-webui](https://github.com/open-dynaMIX/simple-mpv-webui) that was the reason I found the issue).
