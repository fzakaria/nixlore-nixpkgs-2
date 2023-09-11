From: "tvandriessel-cb" <tvandriessel-cb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intellij IDEA: broken git pull/push through ssh due to `GLIBC_ABI_DT_RELR' not found
Date: Mon, 11 Sep 2023 11:52:15 +0000
Message-ID: <250938.c1713725024@nixpkgs.nixlore.dev>
In-Reply-To: <250938@nixpkgs.nixlore.dev>
References: <250938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250938#issuecomment-1713725024
X-GitHub-Login: tvandriessel-cb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been encountering the same issue for a few weeks now. I first noticed it while trying to open diffs in PRs; I won't see any notification in the UI (it just keeps spinning), but the terminal that's running IDEA will show the error.

Error:
```
Caused by: com.intellij.openapi.vcs.VcsException: <b>Fetch Failed</b><br/>/usr/bin/ssh: /lib/x86_64-linux-gnu/libc.so.6: version `GLIBC_ABI_DT_RELR&#39; not found (required by /nix/store/9la894yvmmksqlapd4v16wvxpaw3rg70-glibc-2.37-8/lib/libpthread.so.0)<br/>Could not read from remote repository.<br/><br/>Please make sure you have the correct access rights<br/>and the repository exists.
```
Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.0-32-generic, Ubuntu, 22.04.3 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

```
