From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocrmypdf: 12.5.0 -> 12.6.0
Date: Wed, 06 Oct 2021 14:40:45 +0000
Message-ID: <140378.c936383685@nixpkgs.nixlore.dev>
In-Reply-To: <140378@nixpkgs.nixlore.dev>
References: <140378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140378#issuecomment-936383685
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda

I found the source store path from before on the r-ryantm server. It wasn't garbage collected!
```
$ diff ngysi7v85z9ryfnwkv5gbf1zldv1x9qn-source/ /nix/store/w38w56px10rvgvcxn5s1a7k0w0jkncy0-source/
Common subdirectories: ngysi7v85z9ryfnwkv5gbf1zldv1x9qn-source/debian and /nix/store/w38w56px10rvgvcxn5s1a7k0w0jkncy0-source/debian
Common subdirectories: ngysi7v85z9ryfnwkv5gbf1zldv1x9qn-source/.docker and /nix/store/w38w56px10rvgvcxn5s1a7k0w0jkncy0-source/.docker
Common subdirectories: ngysi7v85z9ryfnwkv5gbf1zldv1x9qn-source/docs and /nix/store/w38w56px10rvgvcxn5s1a7k0w0jkncy0-source/docs
diff ngysi7v85z9ryfnwkv5gbf1zldv1x9qn-source/.git_archival.txt /nix/store/w38w56px10rvgvcxn5s1a7k0w0jkncy0-source/.git_archival.txt
1c1
< ref-names: HEAD -> master, tag: v12.6.0
\ No newline at end of file
---
> ref-names: tag: v12.6.0
\ No newline at end of file
Common subdirectories: ngysi7v85z9ryfnwkv5gbf1zldv1x9qn-source/.github and /nix/store/w38w56px10rvgvcxn5s1a7k0w0jkncy0-source/.github
Common subdirectories: ngysi7v85z9ryfnwkv5gbf1zldv1x9qn-source/misc and /nix/store/w38w56px10rvgvcxn5s1a7k0w0jkncy0-source/misc
Common subdirectories: ngysi7v85z9ryfnwkv5gbf1zldv1x9qn-source/requirements and /nix/store/w38w56px10rvgvcxn5s1a7k0w0jkncy0-source/requirements
Common subdirectories: ngysi7v85z9ryfnwkv5gbf1zldv1x9qn-source/src and /nix/store/w38w56px10rvgvcxn5s1a7k0w0jkncy0-source/src
Common subdirectories: ngysi7v85z9ryfnwkv5gbf1zldv1x9qn-source/tests and /nix/store/w38w56px10rvgvcxn5s1a7k0w0jkncy0-source/tests
```
To me this looks like this is a problem with us not stripping some details from the git meta-data.

https://matrix.to/#/!LemuOOvbWqRXodtSsw:nixos.org/$9srBsjCCzosGX_wU4AFR3M70SB5orVfCOF5EgpSQfAQ?via=nixos.org&via=matrix.org&via=matrix.mayflower.de
