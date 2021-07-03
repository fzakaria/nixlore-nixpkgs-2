From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.build: 0.3.0 -> 0.5.1
Date: Sat, 03 Jul 2021 05:57:58 +0000
Message-ID: <129044.c873352374@nixpkgs.nixlore.dev>
In-Reply-To: <129044@nixpkgs.nixlore.dev>
References: <129044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129044#issuecomment-873352374
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like devpi-client is not compatible with its yaml library:

```
AttributeError: 'DynamicStrictYAMLLoader' object has no attribute 'comment_handling'
```

Related upstream commit: https://github.com/devpi/devpi/commit/4d80c40fee27120c33a90adb49a1ca1e5ea73518#diff-b6fc1d7582d77065dd1f6044e54715320263b72895fe9608699ab4ae3d7a23b5R43

Pinning `strictyaml` in devpi-server would help.
