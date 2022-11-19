From: "sg2002" <sg2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.hostname Hydra failure on i686
Date: Sat, 19 Nov 2022 11:26:19 +0000
Message-ID: <201880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201880
X-GitHub-Login: sg2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZHF: https://github.com/NixOS/nixpkgs/issues/199919
ZHF i686: https://github.com/NixOS/nixpkgs/issues/200691

[Currently](https://malob.github.io/nix-review-tools-reports/nixos:trunk-combined/nixos_trunk-combined_1785737.html) hostname-1.0 is the most significant broken package on i686, since it leads to other 33 failures, with some important ones like pantheon.

But, I could not reproduce it on my test machine and was able to get pantheon running just fine. I'm currently checking other failures, but I strongly suspect that this is a Hydra-only issue.

Our tools lead us to [the redmine pgsql](https://hydra.nixos.org/build/198293536) job, which seems to be the initial place where haskellPackages.hostname is getting built in our jobset. So my working theory is that when the Redmine job fails due to some unrelated issue, it happens when the hostname is getting built and it mistakenly marks it as broken, even though it's not.

Forgive me if I'm all wrong, since my Hydra knowledge is limited. Anyway, here I need someone with more Hydra knowledge(and access) to look into this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201880
