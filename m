From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koreader: init at 2022.05.1 (built from source)
Date: Thu, 23 Jun 2022 04:25:04 +0000
Message-ID: <178557.rc904505418@nixpkgs.nixlore.dev>
In-Reply-To: <178557.rc904447011@nixpkgs.nixlore.dev>
References: <178557@nixpkgs.nixlore.dev> <178557.rc904447011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178557#discussion_r904505418
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/koreader/vendored.nix b/pkgs/applications/misc/koreader/vendored.nix
> @@ -0,0 +1,233 @@
> +# The bad news: the contents of this file are updated by hand because
> +# the upstream data are in "cmake syntax" for which there does not

Yes I believe it would be error-prone.  I'm also not a fan of "parsing" with regexes.  I volunteer to manually maintain `vendored.nix`.

If koreader kept its version list in *a format that could be parsed* (csv or json or toml or something like that) I would certainly be in favor of parsing that automatically.  But AFAICT cmake syntax is not parseable by anything other than cmake.

I did use a script to do most of the work of initially populating `vendored.nix`.  However there is enough freedom in the syntax of cmake (or any other reasonably-powerful language) that, going forward, maintaining the script is more work than maintaining `vendored.nix`.  Keep in mind that koreader's build process *will let us know* when we need to update it and which package needs to be updated: koreader will fail to find the git-hash or git-tag it is looking for, will attempt to access the network, and will get blocked by the nix sandbox.  The build of `thirdparty/somepackage` will fail at that point, signaling that we need to update the `vendored.nix` entry for `somepackage`.  The only thing that would be left to automate is extracting the new git-hash for `somepackage`.
