From: "milibopp" <milibopp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PHP environments try to load extensions more than once
Date: Tue, 22 Jun 2021 18:28:35 +0000
Message-ID: <127820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127820
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Some PHP environments create warnings like these:

```
Warning: Module "xml" is already loaded in Unknown on line 0
```

**To Reproduce**
Steps to reproduce the behavior:
1. Create a PHP environment with only the XML extension in it like

```nix
pkgs.mkShell {
  buildInputs = [
    (pkgs.php.buildEnv {
      extensions = { all, enabled }: [ all.xml ];
    })
  ];
}
```

2. Run `php -r ""`, for example.
3. Observe the warning.

Here is [a flake-based gist](https://gist.github.com/milibopp/c3612010ececc9c5a4291a9c31e37575) to help reproduce it.

**Expected behavior**
No warnings should appear.

**Additional context**
This makes it impossible to run a somewhat older Symfony 3.x project of ours.
I get warnings about every extension installed and errors about undefined names like [this one](https://stackoverflow.com/questions/42785051/notice-undefined-property-domdocumentdocumentelement), when actually trying to run code.

**Notify maintainers**
@globin @talyz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127820
