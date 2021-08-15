From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cryptpad version 4.7.0 is out, but nixpkgs' is at 3.20.1
Date: Sun, 15 Aug 2021 22:05:47 +0000
Message-ID: <128154.c899116031@nixpkgs.nixlore.dev>
In-Reply-To: <128154@nixpkgs.nixlore.dev>
References: <128154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128154#issuecomment-899116031
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated my `nginx` configuration, and got cryptpad to work!
Thanks @DavHau @happysalada for the PR and the follow-up support.

On a side note, having to manually go through the changelog and edit the default configuration puts the burden on the users; Feels like this should be handled by the package maintainer...
Couldn't (shouldn't) we provide a toggle option `services.cryptpad.withNginxConfig` (or alike) that reflects the configuration (more or less, see note below) given upstream?

*Note*: the configuration they give cannot be used straightforwardly in `services.nginx.virtualhosts.<name>.extraConfig` because it fails `gixy` validation (see xwiki-labs/cryptpad#604 upstream); So one needs to duplicate several `add_header` under each location setting `add_header`.
