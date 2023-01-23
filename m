From: "andrewhamon" <andrewhamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update watchman (and create all the packages it now depends on)
Date: Mon, 23 Jan 2023 19:32:28 +0000
Message-ID: <181787.c1400871367@nixpkgs.nixlore.dev>
In-Reply-To: <181787@nixpkgs.nixlore.dev>
References: <181787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181787#issuecomment-1400871367
X-GitHub-Login: andrewhamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: scoping down `patchShebangs`, it seems the relevant files are pretty scattered. A list I arrived at that scoped things down somewhat, while trying to avoid being hyper-specific, is this:

```
autogen.sh
build/fbcode_builder
install-system-packages.sh
run-tests.sh
watchman/build
watchman/integration
watchman/node
watchman/python
watchman/runtests.py
watchman/test
website/publish.sh
```

I think this still touches a significant fraction of files (several hundred at least, out of a total of ~500 files in the watchman repo).

So I'm not sure its worth trying to scope it down unless the size of the watchman repo grows significantly. The more we try to cherry pick things, the more maintenance will be required when upgrading.
