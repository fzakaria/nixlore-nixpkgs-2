From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libmodsecurity bump version and fix CVE-2020-15598
Date: Tue, 15 Sep 2020 17:12:09 +0000
Message-ID: <98005.c692852469@nixpkgs.nixlore.dev>
In-Reply-To: <98005@nixpkgs.nixlore.dev>
References: <98005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98005#issuecomment-692852469
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch was taken from the corerulesset [blog post] and the PR should reproduce the recommended build instructions. 

> [...] Since Trustwave does not want to release a new version, we are providing you with a backported patch for the vanilla ModSecurity 3.0.4. Please note that this is the patch that the Debian packaging team as well as NGINX will be using for their security updates.
> 
> cve-2020-15598.patch
> 
> This patch is a backport of the git commit, that brings back the former behavior of the regular expression matching. [...]

As I understand the issue: Matching behaviour changed from version 2.x to 3.x, and some rules (in the coreruleset) can now trigger resource exhaustion. CRS team wants modsecurity to fix it (that is what the patch should do). Modsecurity team wants CRS to fix their rules.

[blog post]: https://coreruleset.org/20200914/cve-2020-15598/
