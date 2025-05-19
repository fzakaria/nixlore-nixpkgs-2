From: "nikableh" <nikableh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing `libnss_sss.so.2` where needed.
Date: Mon, 19 May 2025 16:50:03 +0000
Message-ID: <230110.c2891673780@nixpkgs.nixlore.dev>
In-Reply-To: <230110@nixpkgs.nixlore.dev>
References: <230110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230110#issuecomment-2891673780
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI. In flake's `devShells` you can fix this via this `shellHook`:

```nix
shellHook = ''
  export LD_LIBRARY_PATH=${pkgs.sssd}/lib
'';
```

https://discourse.nixos.org/t/whoami-cannot-find-name-for-user-id-in-nix-develop/64460/3
