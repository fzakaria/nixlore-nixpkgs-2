From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to maintain helper script documentation?
Date: Thu, 21 Apr 2022 10:40:35 +0000
Message-ID: <169570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169570
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Improving documentation should be easy. But changing comments in core dependencies such as `patch-shebangs.sh` causes [mass rebuilds](https://github.com/NixOS/nixpkgs/pull/121015#discussion_r854986018). That way it is not practical to maintain the manual and keep it in sync with the scripts it is documenting.

### Expected behavior
Desirable properties:
- script documentation visible in the manual
- script documentation available in place
- single source of truth

Compromises:
- provide means of bidirectional navigation
  #121015 already adds links to the source. How would one reference a manual section from a shell script comment? Links may break, section names may change and would have to be found manually.
- maintain double book keeping
  This may work for a while, but requires creation and strict observation of contributing guidelines not to lose track, and does not scale.
 - add mechanism to extract script documentation into the manuals
   This satisfies all requirements, but adds significant complexity and yet more code to maintain.

@roberth you brought this up https://github.com/NixOS/nixpkgs/issues/129741#issuecomment-1011217958 https://github.com/NixOS/nixpkgs/pull/121015#discussion_r854986018

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169570
