From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/zsh-history: Fix matching prompt
Date: Fri, 02 Jul 2021 18:56:21 +0000
Message-ID: <129016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129016
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In commit fbbaa4d40f73a5350671f286b07ab3dc58f07321, the Zsh default prompt has changed from `walters` to `suse`. So instead of:

```
root@default>
```

... we now have:

```
root@default:~/ >
```

However, in the NixOS VM test, we are matching `root@default>`, which doesn't include the current working directory and thus eventually leads to a test failure after timing out.

To fix this, I changed the regex to include a newline at the beginning and made sure that the hostname ends with a word boundary. This way it doesn't matter whether the prompt is `walters` or `suse`, because after all the test is not about the prompt but about whether the history mechanism works (or not).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/129016
base-commit: a143a6dd34cd72fe24962988c7eccb97b1173fac
