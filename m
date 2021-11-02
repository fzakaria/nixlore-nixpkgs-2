From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchYarnDeps: git fetch not working on specific lockfile
Date: Tue, 02 Nov 2021 10:16:09 +0000
Message-ID: <144200.c957301021@nixpkgs.nixlore.dev>
In-Reply-To: <144200@nixpkgs.nixlore.dev>
References: <144200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144200#issuecomment-957301021
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem here is the difference between `https://github.com/...` and `git+https://github.com/...`. yarn itself uses some magical logic to assign the resolved field to a fetcher (git, https, ...). fetchYarnDeps sees the `https://` prefix and tries to download it as a file via https.

You can try patching the lockfile to say `git+https`. hedgedoc does this. yarn2nix also has the same problem.
