From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Darwin platform versions
Date: Mon, 12 Apr 2021 05:36:08 +0000
Message-ID: <111988.c817496426@nixpkgs.nixlore.dev>
In-Reply-To: <111988@nixpkgs.nixlore.dev>
References: <111988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111988#issuecomment-817496426
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thefloweringash Are you going to change https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/darwin/xcode/sdk-pkgs.nix later then?

Updated to include this. I don't know of any example that uses it in the nixpkgs tree so I haven't tested it. If anyone that relies on cross compiling to iPhone has a chance to test it, it would be appreciated.

> Also, was the `MACOSX_DEPLOYMENT_TARGET` issues resolved? This sounds like the sort of thing where we could do `MACOSX_DEPLOYMENT_TARGET` and `MACOSX_DEPLOYMENT_TARGET_FOR_BUILD`, and the build compiler would the "suffix salt" black magic to get the right one. (c.f. the pkg-config wrapper and `PKG_CONFIG_PATH` for the most self-contained example of that.)

I've now added support for the `MACOSX_DEPLOYMENT_TARGET_FOR_BUILD` variable, which required making a variable mangler that operated on a singular value.

> Is this ready now?

I believe so.
