From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cutter: 1.12.0 -> 2.0.0
Date: Thu, 08 Apr 2021 10:32:35 +0000
Message-ID: <118041.c815650469@nixpkgs.nixlore.dev>
In-Reply-To: <118041@nixpkgs.nixlore.dev>
References: <118041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118041#issuecomment-815650469
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I packaged a plugin rizin/cutter plugin [rz-ghidra.nix](https://gist.github.com/tnias/dee7e9b1e7af882cc427f00709fbea76). Manually copying the artifacts into one of the search paths works. Search paths are fetched in [getPluginDirectories](https://github.com/rizinorg/cutter/blob/18124723c99bd4fdc1d50e894da864162b1cf6d1/src/plugins/PluginManager.cpp#L95) and depend on environment variables that are set in cutters qt application wrapper.
> 
> How would I add the plugin in a elegant way? Adding it as a dependency results in an infinite recursion.

There could be a wrapper around cutter that sets CUTTER_EXTRA_PLUGIN_DIRS to the plugins you specified.
