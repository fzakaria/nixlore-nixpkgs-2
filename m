From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] defaultPkgConfigPackages: init
Date: Sat, 28 Jan 2023 07:14:00 +0000
Message-ID: <212282.c1407315997@nixpkgs.nixlore.dev>
In-Reply-To: <212282@nixpkgs.nixlore.dev>
References: <212282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212282#issuecomment-1407315997
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you want json, the file can be converted and loaded with some functions

I think that would be a good change. Having it as a `.nix` function restricts usage unnecessarily. Examples:
  - lang2nix pipelines aren't necessarily implemented in pure nix. They might need to access the data from another language, which is hard, if the data can only be accessed by evaluating .nix code.
  - Overridability: Hiding information behind functions seems to be a cause of anit-patterns like `override`, `overrideAttrs`. If the information is a simple mapping, let's expose it as such. This can only make it more flexible and doesn't cost us much.
