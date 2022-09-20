From: "j-hui" <j-hui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build Jekyll site due to Nokogiri failures
Date: Tue, 20 Sep 2022 18:32:05 +0000
Message-ID: <185841.c1252755630@nixpkgs.nixlore.dev>
In-Reply-To: <185841@nixpkgs.nixlore.dev>
References: <185841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185841#issuecomment-1252755630
X-GitHub-Login: j-hui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't been able to fix this; I didn't have time to try out everyone's detailed suggestions, though I did try various combinations of deleting the Gemfile.lock, adding constraints, playing around with hashes, etc. I moved on because I just wanted something that "Just Works:tm:".

My workaround is to use Docker. In particular, I just needed something that would build and serve my github-pages site, so that I can preview my site locally. Do that, I just run:

```sh
docker run -it --rm -v $(PWD)/docs:/usr/src/app -p "4000:4000" starefossen/github-pages
```

I stuck this in a Makefile for convenient access.

In the meantime, I'll leave this issue open since there the underlying issue still does not seem to have been fixed.
