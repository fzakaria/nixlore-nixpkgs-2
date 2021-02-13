From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakeonlan: init at 0.41
Date: Sat, 13 Feb 2021 08:04:57 +0000
Message-ID: <112962.r589952097@nixpkgs.nixlore.dev>
In-Reply-To: <112962@nixpkgs.nixlore.dev>
References: <112962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112962#pullrequestreview-589952097
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set
- [x] package build (see https://github.com/NixOS/nixpkgs/pull/112962#issuecomment-778579504)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-112962]$ ./results/wakeonlan/bin/wakeonlan -h
Usage
    wakeonlan [-h] [-v] [-i IP_address] [-p port] [-f file] [[hardware_address] ...]

Options
    -h
        this information
[...]
```

Looks good to me.

There is one concern. `python3Packages.wakeonlan` also creates a `wakeonlan` executable. This could lead to confusion if users installs both in one environment (by accident or on purpose).
