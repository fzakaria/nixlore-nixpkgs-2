From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Merge ungoogled-chromium back into the chromium expressions
Date: Wed, 09 Dec 2020 19:41:31 +0000
Message-ID: <106475.c742004145@nixpkgs.nixlore.dev>
In-Reply-To: <106475@nixpkgs.nixlore.dev>
References: <106475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106475#issuecomment-742004145
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw this is the `nix-diff` output (explains the rebuild that the second commit causes, s. commit message):
```
$ nix-diff /nix/store/nl4b0hwiaaahpfr910qhamr6r70j70cv-ungoogled-chromium-87.0.4280.88.drv /nix/store/z2br0hkbvrgbqdmwyzr5a5ignn5rhs43-ungoogled-chromium-87.0.4280.88.drv
- /nix/store/nl4b0hwiaaahpfr910qhamr6r70j70cv-ungoogled-chromium-87.0.4280.88.drv:{out}
+ /nix/store/z2br0hkbvrgbqdmwyzr5a5ignn5rhs43-ungoogled-chromium-87.0.4280.88.drv:{out}
• The input named `chromium-unwrapped-87.0.4280.88` differs
  - /nix/store/iddxb9yrhc6anvz3c3blbrcfvr8hmkn7-chromium-unwrapped-87.0.4280.88.drv:{out,sandbox}
  + /nix/store/jx2dbhdgwkhn10q77wlyj4bfhjjh01fl-chromium-unwrapped-87.0.4280.88.drv:{out,sandbox}
  • The environments do not match:
      channel=stabungoogled-chromium
• Skipping environment comparison
```

The color is missing but it's basically `channel=stable` vs. `channel=ungoogled-chromium` in `/nix/store/iddxb9yrhc6anvz3c3blbrcfvr8hmkn7-chromium-unwrapped-87.0.4280.88.drv`. AFAIK `channel` shouldn't even be set as environment variable (probably happened on accident due to the complexity of `common.nix`) but that seems outside the scope of this PR. Anyway, the two outputs/realizations of the derivation should remain unchanged (assuming none of the build scripts happen to read an environment variable called `channel`).
