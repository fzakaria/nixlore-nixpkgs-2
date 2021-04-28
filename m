From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: black nixos test linting
Date: Wed, 28 Apr 2021 18:29:14 +0000
Message-ID: <121066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121066
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/f93ecc4f6bc60414d8b73dbdf615ceb6a2c604df/nixos/lib/testing-python.nix#L152

This linting is good but it should ignore line length as there might be unpredictable valuables (e.g. nix store paths) rendered into the scripts that break in arbitrary instances.

eg:

```python
      kube.wait_until_succeeds(
          "kubectl apply -f ${config.kubernetes.result}"
      )
```

or

```python
      kube.wait_until_succeeds("kubectl apply -f ${config.kubernetes.result}")
```

depends solely on the length of the actual `config.kubernetes.result` string.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121066
