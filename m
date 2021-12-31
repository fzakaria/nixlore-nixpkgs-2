From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: copy web assets instead of symlinking
Date: Fri, 31 Dec 2021 19:47:57 +0000
Message-ID: <152675.c1003442175@nixpkgs.nixlore.dev>
In-Reply-To: <152675@nixpkgs.nixlore.dev>
References: <152675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152675#issuecomment-1003442175
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm happy to try to take this upstream, but I'm not clear on what exactly we'd want from kodi, so I'd want to do a little discussion among us before I'd feel comfortable filing an issue upstream. Do you have any concrete requests in mind, @aanderse? Some ideas:

1. We could ask kodi for an option to "dangerously" turn off this [`realpath`](https://github.com/xbmc/xbmc/blob/4ac445c4a9f3080895bfcc34e7115e2de5b66d22/xbmc/utils/FileUtils.cpp#L297). This might be analogous to apache's `FollowSymLinks` option, although I'm not fully grok-ing the docs on it. It *is* interesting to note that maybe this isn't such a dangerous behavior to have. From the [apache docs](https://httpd.apache.org/docs/2.4/mod/core.html):

   > Omitting this option should not be considered a security restriction, since symlink testing is subject to race conditions that make it circumventable.
2. Ask kodi for an option to make [this whitelist](https://github.com/xbmc/xbmc/blob/4ac445c4a9f3080895bfcc34e7115e2de5b66d22/xbmc/utils/FileUtils.cpp#L264) an arbitrarily long list of folders.
3. Something else entirely? Is it possible that nix already has to deal with this with other embedded webservers in other places? Perhaps there's some "prior art" we can use for inspiration? I'm very new to nix, so I don't know how to find any such inspiration.
