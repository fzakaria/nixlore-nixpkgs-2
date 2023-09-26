From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser: rename from tor-browser-bundle-bin
Date: Tue, 26 Sep 2023 08:40:23 +0000
Message-ID: <256941.c1735089566@nixpkgs.nixlore.dev>
In-Reply-To: <256941@nixpkgs.nixlore.dev>
References: <256941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256941#issuecomment-1735089566
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since git generally supports backporting changes for renamed files (as long as those files were correctly detected as being renamed) the only issue would be conflicts of the file contents.
There are a few changes in `meta` section in this PR, but as long as we don't touch those parts of the meta section until the next release, I think we should be fine.

I've just tested cherry-picking the commits from #256934 onto my [`tor-browser-rename`](https://github.com/felschr/nixpkgs/tree/tor-browser-rename) branch, and there were no conflicts:
```sh
git cherry-pick -x bb7991e60db24d1c0310f27596bb9689ac6d04ca 65dffe5455604fc4d10e06c6b581d8bcde2bb94b
```

The only issue would be that backport PRs by ofborg would use `tor-browser:` in the commit message, which wouldn't really be correct for the 23.05 release branch anymore. Probably not that big of an issue, though.
