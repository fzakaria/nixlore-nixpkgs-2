From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreoffice: Templates for LibreOffice Impress
Date: Thu, 20 Aug 2020 18:47:19 +0000
Message-ID: <94753.c677835691@nixpkgs.nixlore.dev>
In-Reply-To: <94753@nixpkgs.nixlore.dev>
References: <94753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94753#issuecomment-677835691
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli 

> Can you point libreoffice to a certain location to look for templates at all?

If they're located at "/lib/libreoffice/share/template/" they should be discovered by default if LibreOffice has access to that path.
> 
> What's the size of these templates when built? Given libreoffice itself is ~500MiB, some more MiB probably are fine, if a version without templates can still be built by passing `null` instead of the templates.

It's around ~100MB.

I personally would prefer a package called "libreofficePlugins.impress-templates" making room for more plugins at a later time.

I'm a bit stuck on this as different packages write there plugins.nix in a different way.
I've looked a several plugins.nix (eg. from kodi, deadbeef and chromium) but have yet to find a proper way.

My plan is to do a "callPackage" for libreofficePlugins in either all-packages.nix or default.nix for libreoffice and then the user can specify to build all plugins or just impress-templates and by default none would get build.

A link to an inspirational plugins.nix or a hint in the right direction would be very appreciated.
