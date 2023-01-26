From: "andrewhamon" <andrewhamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update watchman (and create all the packages it now depends on)
Date: Thu, 26 Jan 2023 17:10:27 +0000
Message-ID: <181787.c1405327928@nixpkgs.nixlore.dev>
In-Reply-To: <181787@nixpkgs.nixlore.dev>
References: <181787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181787#issuecomment-1405327928
X-GitHub-Login: andrewhamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I think its all ready now. A few follow ups on your prior feedback:

- I changed `WATCHMAN_STATE_DIR` back to `/tmp`.
  - This is functionally equivalent to the prior version (`--disable-statedir` didn't actually disable the statedir, it forced it to use `/tmp`).
  - **This is the only solution I could find that doens't result in a broken-by-default package**.
    - If we use `/run/watchman`, the package isn't usable without the help of `sudo` to first create `/run/watchman`
  - [ I opened an issue upstream about this.](https://github.com/facebook/watchman/issues/1092).
- `patchShebangs` does not seem easy to limit in scope without producing a long and brittle list of paths. The number of files in watchman doesn't seem that large (a few hundred) so I think the most maintainable thing is to leave it scoped as `.`

Aside from that, I believe all your feedback has been taken into account!
