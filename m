From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: (cross) invoke ungoogled-chromium via buildPackages
Date: Mon, 24 Apr 2023 06:46:21 +0000
Message-ID: <227710.c1519479680@nixpkgs.nixlore.dev>
In-Reply-To: <227710@nixpkgs.nixlore.dev>
References: <227710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227710#issuecomment-1519479680
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is cross-compilation broken currently

Yes, very much so.  Or rather I don't think nixpkgs' chromium ever did cross compile correctly.

> it's not immediately obvious to me what problem it actually solves

Well, if you cherry-pick all the above PRs except this one and

```
nix build -f . -L pkgsCross.aarch64-multiplatform.ungoogled-chromium
```

on a non-aarch64 machine, you'll get a build failure when your non-aarch64 machine tries to execute a python script in ungoogled-chromium which had its shebang patched to something like

```
#!/nix/store/.....-aarch64-unknown-linux-gnu-python3.11/bin/python3
...
```

So basically it's trying to execute the aarch64 python binary on your build machine (which is not aarch64).

This is the fix for that one specific problem.  There are many others (in chromium -- I think this is the only one in the ungoogled-chromium portion).
