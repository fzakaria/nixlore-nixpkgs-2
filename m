From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add gnome41Extensions
Date: Wed, 20 Oct 2021 10:49:41 +0000
Message-ID: <142215.c947549353@nixpkgs.nixlore.dev>
In-Reply-To: <142215@nixpkgs.nixlore.dev>
References: <142215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142215#issuecomment-947549353
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I would try to also keep the GNOME 40 extensions because they are likely compatible (the user can set an option to disable GNOME's version check). So maybe try going with `gnomeExtensions = lib.trivial.pipe (gnome40Extensions // gnome41Extensions) [`.

I don't think this would work, because in the `metadata.json` you have supported versions and if it is not met GNOME will never load the extension. But you can always try to override it manually and see what happens. But this will already upgrade a lot of extensions.

> On another note, I had a look at `extensionOverrides.nix` and suggest the following changes:

I've applied your patch. It is a lot more readable.
