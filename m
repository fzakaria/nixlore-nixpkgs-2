From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] [staging] fetchFromGitHub: name source with content intristic to the value
Date: Tue, 04 Jan 2022 16:24:09 +0000
Message-ID: <153386.c1004951676@nixpkgs.nixlore.dev>
In-Reply-To: <153386@nixpkgs.nixlore.dev>
References: <153386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153386#issuecomment-1004951676
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using `source` was introduced in [c3255fe](https://github.com/NixOS/nixpkgs/commit/c3255fe8ec326d2c8fe9462d49ed83aa64d3e68f) to get similar store paths as the builtin fetchers.

This is only true of the fetchers which don't unpack the contents. When you fetch an archive, generally it already has project and version information which upstream determined.

```
[08:19:47] jon@jon-desktop /home/jon/projects/nixpkgs (avoid-fetchfromgithub-footgun)
$ nix-build -A python3Packages.requests.src
/nix/store/z5aq7a1gd57hpdsvv90rsq6vmw9w0lb9-requests-2.26.0.tar.gz
```

For fetchFromGitHub, it doesn't behave like the builtin fetchers anyway:
```
# master
[08:22:25] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ nix-build -A python3Packages.angr.src
/nix/store/k4m51b5rvx6mhdrraq5in3nfj6nvjp09-source

# with PR changes
[08:21:55] jon@jon-desktop /home/jon/projects/nixpkgs (avoid-fetchfromgithub-footgun)
$ nix-build -A python3Packages.angr.src
/nix/store/qpzd5wb5g7kpviv7csd8qzjglqry2lhh-angr-v9.1.10913-src
```

For Content-addressability, the FODs compute to the same contents:
```
[08:21:22] jon@jon-desktop /home/jon/projects/nixpkgs/pkgs/development/python-modules (avoid-fetchfromgithub-footgun)
$ nix-hash /nix/store/qpzd5wb5g7kpviv7csd8qzjglqry2lhh-angr-v9.1.10913-src
c991903bf31ef3dd7975919005e19b65
[08:23:41] jon@jon-desktop /home/jon/projects/nixpkgs/pkgs/development/python-modules (master)
$ nix-hash /nix/store/k4m51b5rvx6mhdrraq5in3nfj6nvjp09-source
c991903bf31ef3dd7975919005e19b65
```

I'm not super familiar to how CAS is being implemented, but I feel like this should be a handled use case.
