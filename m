From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3: 4.18.2 -> 4.18.3
Date: Wed, 04 Nov 2020 08:29:22 +0000
Message-ID: <102615.c721587397@nixpkgs.nixlore.dev>
In-Reply-To: <102615@nixpkgs.nixlore.dev>
References: <102615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102615#issuecomment-721587397
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's weird. The only functional change between i3-4.18.2 and i3-4.18.3 is [this single commit](https://github.com/i3/i3/commit/654e2cefa6effa10170977e6f5b1f065b75e9d3f), which not related to cairo. i3 depends on pango and pango has cairo in its `propagatedBuildInputs`.

If I run `echo $NIX_CFLAGS_COMPILE|tr ' ' '\n'|grep cairo` in my nixpkgs-review/pr-102615 shell, I get:
```/nix/store/ij5rnq40r5b7x0f2b8mahg0rrqlx09ir-python3.7-pycairo-1.18.2/include
/nix/store/fn6sjqf47cgalkxgp7dmqi5grp9ifqdm-cairo-1.16.0-dev/include
/nix/store/2i8qx6qrl96yq5k5yfb5w24nz7c7f5mf-python3.8-pycairo-1.18.2/include
/nix/store/ij5rnq40r5b7x0f2b8mahg0rrqlx09ir-python3.7-pycairo-1.18.2/include
/nix/store/fn6sjqf47cgalkxgp7dmqi5grp9ifqdm-cairo-1.16.0-dev/include
/nix/store/2i8qx6qrl96yq5k5yfb5w24nz7c7f5mf-python3.8-pycairo-1.18.2/include
```
I guess that on Darwin, the cairo lines would be missing. Is it the case?
