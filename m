From: "jaybosamiya" <jaybosamiya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failure in installing `texlive.combined.scheme-full` on M1 Mac due to "manman5"
Date: Wed, 16 Nov 2022 20:56:39 +0000
Message-ID: <201415.c1317658671@nixpkgs.nixlore.dev>
In-Reply-To: <201415@nixpkgs.nixlore.dev>
References: <201415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201415#issuecomment-1317658671
X-GitHub-Login: jaybosamiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did some more digging, it appears that this happens when there is at least one other installed package in the profile (here I use `ripgrep` but anything else works too):

```console
$ rm -rf ./tmp*
$ nix-env -p ./tmp -iA nixpkgs.texlive.combined.scheme-full
installing 'texlive-combined-full-2021-final'
$ echo $?
0
```

```console
$ rm -rf ./tmp*
$ nix-env -p ./tmp -iA nixpkgs.ripgrep
installing 'ripgrep-13.0.0'
$ echo $?
0
$ nix-env -p ./tmp -iA nixpkgs.texlive.combined.scheme-full
installing 'texlive-combined-full-2021-final'
building '/nix/store/m0cnzqhm3b3wwsdbja3sw42w1blvp50x-user-environment.drv'...
error: getting status of '/nix/store/vx417mixqb256ym6cdqb3clfxq1b63gk-texlive-bin-2021-doc/doc/manman1': No such file or directory
error: builder for '/nix/store/m0cnzqhm3b3wwsdbja3sw42w1blvp50x-user-environment.drv' failed with exit code 1;
       last 1 log lines:
       > error: getting status of '/nix/store/vx417mixqb256ym6cdqb3clfxq1b63gk-texlive-bin-2021-doc/doc/manman1': No such file or directory
       For full logs, run 'nix log /nix/store/m0cnzqhm3b3wwsdbja3sw42w1blvp50x-user-environment.drv'.
$ echo $?
1
```
