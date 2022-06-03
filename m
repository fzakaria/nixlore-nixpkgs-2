From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium in container `Fontconfig error: Cannot load default config file: No such file: (null)`
Date: Fri, 03 Jun 2022 10:29:22 +0000
Message-ID: <176081.c1145825623@nixpkgs.nixlore.dev>
In-Reply-To: <176081@nixpkgs.nixlore.dev>
References: <176081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176081#issuecomment-1145825623
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem goes away with this patch:

```diff
           "--no-sandbox"
           "--disable-gpu"
         ];
+        Env = [
+          "FONTCONFIG_FILE=${pkgs.fontconfig.out}/etc/fonts/fonts.conf"
+          "FONTCONFIG_PATH=${pkgs.fontconfig.out}/etc/fonts/"
+        ];
       };
     };
     devShells.x86_64-linux.default = pkgs.mkShell {
```

I'm not sure if this is expected behaviour. It was surprising to me TBH.
