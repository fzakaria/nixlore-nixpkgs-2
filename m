From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix wrong URL of fetchPypi
Date: Wed, 29 Mar 2023 16:59:06 +0000
Message-ID: <223771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223771
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example:

```sh
$ wget https://files.pythonhosted.org/packages/py3/t/translate-shell/translate-shell-0.0.19-py3-none-any.whl
2023-03-30 00:53:20 ERROR 404: Not Found.
$ wget https://files.pythonhosted.org/packages/py3/t/translate-shell/translate_shell-0.0.19-py3-none-any.whl
translate_shell-0.0.19-py3-none-any.whl  100%[==================================================================================>]  63.98K   193KB/s    in 0.3s
```

when pname contains `-`, it must be replaced to `_`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/223771
base-commit: a16153a8a5a5797b6e4718690a6e442f9fad63f4
