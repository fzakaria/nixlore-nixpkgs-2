From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atmos: init at 1.4.28
Date: Wed, 07 Sep 2022 07:17:41 +0000
Message-ID: <189186.c1239003156@nixpkgs.nixlore.dev>
In-Reply-To: <189186@nixpkgs.nixlore.dev>
References: <189186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189186#issuecomment-1239003156
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @onny (cc: @azahi @06kellyjac) may I set `doCheck` back to `false` ? I'm seeing `Unexpected errors` in the output and I'm unsure on how to troubleshoot.

This works for me:
```nix
  preCheck = ''
    # Remove tests that depend on a network connection.
    rm -f pkg/vender/component_vendor_test.go
  '';
```
