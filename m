From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitRepo: fix hash
Date: Wed, 02 Jun 2021 03:36:45 +0000
Message-ID: <125317.c852690890@nixpkgs.nixlore.dev>
In-Reply-To: <125317@nixpkgs.nixlore.dev>
References: <125317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125317#issuecomment-852690890
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `gitRepo` doesn't work after this change. This is what I get when downloading `amdvlk`'s sources:
```
Downloading Repo source from https://gerrit.googlesource.com/git-repo
Traceback (most recent call last):
  File "/nix/store/4qqhr7g9ri3n7v6ik9ahlpvyp18wcn4p-git-repo-2.15.3/bin/.repo-wrapped", line 1339, in <module>
    main(sys.argv[1:])
  File "/nix/store/4qqhr7g9ri3n7v6ik9ahlpvyp18wcn4p-git-repo-2.15.3/bin/.repo-wrapped", line 1304, in main
    _Init(args, gitc_init=(cmd == 'gitc-init'))
  File "/nix/store/4qqhr7g9ri3n7v6ik9ahlpvyp18wcn4p-git-repo-2.15.3/bin/.repo-wrapped", line 607, in _Init
    _Clone(url, dst, opt.clone_bundle, opt.quiet, opt.verbose)
  File "/nix/store/4qqhr7g9ri3n7v6ik9ahlpvyp18wcn4p-git-repo-2.15.3/bin/.repo-wrapped", line 912, in _Clone
    if clone_bundle and _DownloadBundle(url, cwd, quiet, verbose):
  File "/nix/store/4qqhr7g9ri3n7v6ik9ahlpvyp18wcn4p-git-repo-2.15.3/bin/.repo-wrapped", line 860, in _DownloadBundle
    r = urllib.request.urlopen(url, context=ssl.create_default_context())
NameError: name 'ssl' is not defined
builder for '/nix/store/4hvds8fv8xmzlm86yg9cf1lj6hrya7sg-amdvlk-src.drv' failed with exit code 1
```
So either this needs to be fixed or the version update needs to be reverted...
