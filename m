From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] exim: add DMARC support
Date: Sat, 25 Jul 2020 06:12:49 +0000
Message-ID: <93357.c663815990@nixpkgs.nixlore.dev>
In-Reply-To: <93357@nixpkgs.nixlore.dev>
References: <93357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93357#issuecomment-663815990
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for making all the changes. Looks almost good to go, I just noticed that some of the opendmarc utilities need shebang patching (and possibly wrapping, I didn't check if the modules are included in the Perl distribution):

```
bash: results/opendmarc/bin/opendmarc-expire: /usr/bin/perl: bad interpreter: No such file or directory
bash: results/opendmarc/bin/opendmarc-import: /usr/bin/perl: bad interpreter: No such file or directory
bash: results/opendmarc/bin/opendmarc-params: /usr/bin/perl: bad interpreter: No such file or directory
bash: results/opendmarc/bin/opendmarc-reports: /usr/bin/perl: bad interpreter: No such file or directory
```
