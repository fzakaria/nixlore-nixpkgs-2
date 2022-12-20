From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: transmission leaks memory
Date: Tue, 20 Dec 2022 22:02:27 +0000
Message-ID: <207047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207047
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After upgrading to 22.11, I noticed that a host I run transmission on had steadily increasing memory usage.
When looking at what runs on this host, I managed to narrow this issue down to transmission.

![image](https://user-images.githubusercontent.com/1229027/208774826-21a090e0-267c-4a96-af2b-019cd41f762c.png)
The host was upgraded on 09.12. On 13.12. transmission was restarted when switching to a new configuration.

I'm currently trying to see if building transmission (from unstable) without the patch introduced in https://github.com/NixOS/nixpkgs/pull/196687, but using `openssl_legacy` (currently only on `master`/`staging-22.11`) instead, might fix this.

Since this occurs in 22.11, but did not in 22.05, I'd assume it's not really an upstream issue.

cc @NickCao 

### Notify maintainers
@astsmtl @vcunat @wizeman

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207047
