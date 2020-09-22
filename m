From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir-ls: init at 0.5.0
Date: Tue, 22 Sep 2020 08:12:23 +0000
Message-ID: <97245.c696574343@nixpkgs.nixlore.dev>
In-Reply-To: <97245@nixpkgs.nixlore.dev>
References: <97245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97245#issuecomment-696574343
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only problem we ever had with that function was when an update of `hex` introduced a second hash value into the lock file and `mix` insisted on "repairing" the lock file for use which was in the old version. This again failed as `mix.lock` was read-only.

And I was pretty sure we reported it as a bug and asked for at least not failing if `mix.lock` can't be written to when runnings a `deps.get`, though I currently can't find the issue neither at the elixir, nor the hex repo.
